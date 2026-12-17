using System.Data;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.Controllers;

[Area("Admin"), Authorize(Roles = "Admin")]
public class EnrollmentsController(CenterContext db) : Controller
{
    public async Task<IActionResult> Index(string? status, string? q)
    {
        var rows = db.Enrollments.AsNoTracking().Include(e => e.Class!).ThenInclude(c => c.Course)
            .Include(e => e.Payments.Where(p => p.Status != "Cancelled")).AsSplitQuery();
        if (status is "Pending" or "Confirmed" or "Cancelled")
            rows = rows.Where(e => e.Status == status);
        else status = null;
        if (!string.IsNullOrWhiteSpace(q))
        {
            q = q.Trim();
            var term = q.ToLowerInvariant();
            rows = rows.Where(e => e.FullName.ToLower().Contains(term) || e.Email.Contains(term)
                || e.Phone.Contains(term) || e.Class!.Name.ToLower().Contains(term));
        }
        ViewBag.Status = status;
        ViewBag.Search = q;
        return View(await rows.OrderByDescending(e => e.Status == "Pending").ThenByDescending(e => e.Id).ToListAsync());
    }

    [HttpPost]
    public async Task<IActionResult> Decide(int id, string decision)
    {
        if (decision is not ("Confirmed" or "Cancelled")) return BadRequest();
        try
        {
            // Serialize the capacity check and the update, even for simultaneous admin requests.
            await using var transaction = await db.Database.BeginTransactionAsync(IsolationLevel.Serializable);
            var row = await db.Enrollments.Include(e => e.Class!).ThenInclude(c => c.Course)
                .SingleOrDefaultAsync(e => e.Id == id);
            if (row == null) return NotFound();
            if (row.Status != "Pending") return Notice("Đăng ký này đã được xử lý.");
            if (decision == "Confirmed")
            {
                var cls = row.Class!;
                if (!cls.IsActive || !cls.Course!.IsActive || cls.StartDate < DateTime.UtcNow.AddHours(7).Date)
                    return Notice("Lớp không còn tuyển sinh. Hãy liên hệ học viên để chọn lớp khác.");
                var taken = await db.OccupiedSeats.CountAsync(e => e.ClassId == row.ClassId && e.Id != id);
                if (taken >= cls.Capacity) return Notice("Lớp đã đủ sĩ số, chưa thể duyệt đăng ký này.");
            }
            if (decision == "Cancelled")
            {
                if (await db.Payments.AnyAsync(p => p.EnrollmentId == id && !p.IsDemo && p.Status != "Cancelled"))
                    return Notice("Đăng ký có đơn payOS. Cần kiểm tra và xử lý giao dịch trước khi từ chối.");
                await db.Payments.Where(p => p.EnrollmentId == id && p.IsDemo && p.Status == "Pending")
                    .ExecuteUpdateAsync(s => s.SetProperty(p => p.Status, "Cancelled"));
            }
            row.Status = decision;
            await db.SaveChangesAsync();
            await transaction.CommitAsync();
            return Notice(decision == "Confirmed" ? $"Đã duyệt đăng ký #{id}." : $"Đã từ chối đăng ký #{id}.");
        }
        catch (Exception e) when (DatabaseConflict.Concurrent(e))
        {
            return Notice("Có người đang cập nhật lớp. Hãy kiểm tra sĩ số và thử lại.");
        }
    }

    [HttpPost]
    public async Task<IActionResult> LinkStudent(int id, bool verified)
    {
        if (!verified) return Notice("Hãy xác minh thông tin với học viên trước khi liên kết.");
        var row = await db.Enrollments.AsNoTracking().SingleOrDefaultAsync(e => e.Id == id);
        if (row == null) return NotFound();
        var accountId = await db.Accounts
            .Where(a => a.Email == row.Email && a.Role == "Student" && a.IsActive)
            .Select(a => (int?)a.Id).SingleOrDefaultAsync();
        if (!accountId.HasValue)
            return Notice("Chưa có tài khoản học viên hoạt động với email này. Hãy hướng dẫn học viên tạo tài khoản.");
        try
        {
            var count = await db.Enrollments
                .Where(e => e.Id == id && e.AccountId == null && e.Status != "Cancelled" && e.Email == row.Email)
                .ExecuteUpdateAsync(updates => updates.SetProperty(e => e.AccountId, accountId));
            return Notice(count == 1 ? $"Đã liên kết học viên cho đăng ký #{id}." : "Đăng ký không còn cần liên kết.");
        }
        catch (Exception e) when (DatabaseConflict.Duplicate(e))
        {
            return Notice("Tài khoản đã có đăng ký khác trong lớp này.");
        }
    }

    private IActionResult Notice(string message)
    {
        TempData["EnrollmentNotice"] = message;
        return RedirectToAction(nameof(Index));
    }
}
