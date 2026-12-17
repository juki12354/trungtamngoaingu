using System.Data;
using System.Security.Cryptography;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Services;

public sealed class TuitionService(CenterContext db, PayOsGateway gateway, IConfiguration config, IWebHostEnvironment env)
{
    public bool Demo => env.IsDevelopment() && config["PayOS:Mode"] == "demo";
    public bool Live => config["PayOS:Mode"] == "payos" && gateway.IsConfigured;
    public bool Enabled => Demo || Live;

    public const string Verified = "Đã kiểm tra giao dịch với payOS.";

    public IQueryable<Payment> Current(int enrollment)
        => db.Payments.AsNoTracking().Where(p => p.EnrollmentId == enrollment && p.IsDemo == Demo && p.Status != "Cancelled");

    // Only the enrollment POST and an authenticated/guest-bound checkout POST may create a link.
    public async Task<string?> Start(int enrollment)
    {
        if (!Enabled) return "Trung tâm chưa bật kênh thu học phí.";
        try
        {
            var (bill, created) = await Reserve(enrollment);
            if (!bill.IsDemo && bill.Status == "Pending" && bill.PaymentLinkId == null)
            {
                if (!created && bill.CreatedAt > DateTime.UtcNow.AddSeconds(-25))
                    return "Đang xác minh đơn vừa tạo. Vui lòng chờ trong giây lát.";
                try
                {
                    var response = await gateway.CreateAsync(bill.OrderCode, bill.Amount, $"/thanh-toan/{enrollment}");
                    await Apply(bill, response);
                }
                catch (PayOsRejectedException) when (created)
                {
                    // A refused first POST created no bank order. Never discard an uncertain previous attempt.
                    await db.Payments.Where(p => p.Id == bill.Id && !p.IsDemo && p.Status == "Pending" && p.PaymentLinkId == null)
                        .ExecuteUpdateAsync(s => s.SetProperty(p => p.Status, "Cancelled"));
                    throw;
                }
            }
            return null;
        }
        catch (PayOsException e) { return e.Message; }
        catch (Exception e) when (SqlConflict(e)) { return "Đơn vừa thay đổi. Vui lòng kiểm tra lại."; }
    }

    private async Task<(Payment Bill, bool Created)> Reserve(int id)
    {
        // No HTTP requests while taking locks. A unique filtered index also prevents double checkout.
        await using var tx = await db.Database.BeginTransactionAsync(IsolationLevel.Serializable);
        var row = await db.Enrollments.AsNoTracking().Include(e => e.Class!).ThenInclude(c => c.Course)
            .SingleAsync(e => e.Id == id);
        if (row.Status == "Cancelled" || row.Tuition <= 0)
            throw new PayOsException("Đăng ký này không cần nộp học phí.");
        var active = await Current(id).SingleOrDefaultAsync();
        if (active is { IsDemo: true, Status: "Pending" } && active.ExpiresAt <= DateTime.UtcNow)
        {
            await db.Payments.Where(p => p.Id == active.Id).ExecuteUpdateAsync(s => s.SetProperty(p => p.Status, "Cancelled"));
            active = null;
        }
        if (active != null)
        {
            await tx.CommitAsync();
            return (active, false);
        }
        var cls = row.Class!;
        if (row.Status == "Pending" && (!cls.IsActive || !cls.Course!.IsActive ||
            cls.StartDate < DateTime.UtcNow.AddHours(7).Date ||
            await db.OccupiedSeats.CountAsync(e => e.ClassId == row.ClassId) >= cls.Capacity))
            throw new PayOsException("Lớp không còn nhận đăng ký. Liên hệ trung tâm để đổi lớp trước khi thanh toán.");

        var bill = new Payment {
            EnrollmentId = row.Id, Amount = row.Tuition, IsDemo = Demo,
            // React uses 13 decimal digits. Keep MVC in a disjoint range below 36^9.
            OrderCode = 10_000_000_000_000L + (long)RandomNumberGenerator.GetInt32(1_000_000_000) * 10000
                + RandomNumberGenerator.GetInt32(10000)
        };
        db.Payments.Add(bill);
        await db.SaveChangesAsync();
        await tx.CommitAsync();
        return (bill, true);
    }

    public async Task<string> Sync(Payment bill)
    {
        if (!Live || bill.IsDemo || bill.Status is "Paid" or "Cancelled") return bill.Label;
        try
        {
            var result = await gateway.SyncAsync(bill.OrderCode, bill.Amount, bill.PaymentLinkId);
            await Apply(bill, result);
            return Verified;
        }
        catch (PayOsException e) { return e.Message; }
        catch (Exception e) when (SqlConflict(e)) { return "Cần kiểm tra lại giao dịch này."; }
    }

    public async Task Receive(PayOsNotice notice)
    {
        var bill = await db.Payments.AsNoTracking().SingleOrDefaultAsync(p => !p.IsDemo && p.OrderCode == notice.OrderCode);
        // payOS also sends a signed sample order to test a webhook URL.
        if (bill == null || !notice.Success) return;
        if (bill.Status == "Paid")
        {
            if (bill.PaymentLinkId != notice.LinkId || bill.Amount != notice.Amount || bill.Reference != notice.Reference)
                throw new PayOsException();
            return;
        }
        if (bill.PaymentLinkId == null)
        {
            var confirmed = await gateway.SyncAsync(bill.OrderCode, bill.Amount, null);
            if (confirmed.LinkId != notice.LinkId) throw new PayOsException();
            await Apply(bill, confirmed);
            if (confirmed.Status == "Paid") return;
            if (confirmed.Status == "Cancelled") throw new PayOsException();
        }
        else if (bill.PaymentLinkId != notice.LinkId) throw new PayOsException();
        if (bill.Status == "Cancelled")
            throw new PayOsException("Cần đối soát giao dịch phát sinh sau khi hủy.");
        var valid = bill.Amount == notice.Amount && !string.IsNullOrWhiteSpace(notice.Reference);
        await Apply(bill, new PayOsResult(bill.OrderCode, bill.Amount, notice.LinkId,
            valid ? "Paid" : "Review", null, null, null, valid ? notice.Reference : null));
    }

    private async Task Apply(Payment bill, PayOsResult response)
    {
        // Compare and update atomically: a delayed pending response cannot undo a paid webhook.
        var target = db.Payments.Where(p => p.Id == bill.Id && !p.IsDemo && p.OrderCode == response.OrderCode &&
            p.Amount == response.Amount && (p.PaymentLinkId == null || p.PaymentLinkId == response.LinkId) &&
            (p.Status == "Pending" || (p.Status == "Review" && response.Status == "Paid")));
        if (response.Status == "Pending")
        {
            await target.ExecuteUpdateAsync(s => s
                .SetProperty(p => p.PaymentLinkId, response.LinkId)
                .SetProperty(p => p.CheckoutUrl, response.CheckoutUrl)
                .SetProperty(p => p.QrCode, p => response.QrCode ?? p.QrCode)
                .SetProperty(p => p.ExpiresAt, p => response.ExpiresAt ?? p.ExpiresAt));
            return;
        }
        DateTime? paid = response.Status == "Paid" ? DateTime.UtcNow : null;
        try
        {
            await target.ExecuteUpdateAsync(s => s.SetProperty(p => p.PaymentLinkId, response.LinkId)
                .SetProperty(p => p.Status, response.Status).SetProperty(p => p.Reference, response.Reference)
                .SetProperty(p => p.PaidAt, paid).SetProperty(p => p.QrCode, (string?)null)
                .SetProperty(p => p.CheckoutUrl, (string?)null));
        }
        catch (Exception ex) when (DatabaseConflict.Duplicate(ex))
        {
            await target.ExecuteUpdateAsync(s => s.SetProperty(p => p.Status, "Review"));
        }
    }

    public async Task Simulate(int enrollment, long code, bool success)
    {
        if (!Demo) return;
        var now = DateTime.UtcNow;
        DateTime? paid = success ? now : null;
        await db.Payments.Where(p => p.EnrollmentId == enrollment && p.IsDemo && p.Status == "Pending" &&
            p.OrderCode == code && p.ExpiresAt > now && p.Enrollment!.Status != "Cancelled")
            .ExecuteUpdateAsync(s => s.SetProperty(p => p.Status, success ? "Paid" : "Cancelled")
                .SetProperty(p => p.PaidAt, paid));
    }

    private static bool SqlConflict(Exception e) => DatabaseConflict.Duplicate(e) || DatabaseConflict.Concurrent(e);
}
