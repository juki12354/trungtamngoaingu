using System.Security.Claims;
using System.Text.Json;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Caching.Memory;
using QRCoder;
using VinhLanguages.Models;
using VinhLanguages.Services;

namespace VinhLanguages.Controllers;

public record CheckoutPage(Enrollment Enrollment, Payment? Bill, string? Image, bool Enabled, bool Demo);

[ResponseCache(NoStore = true, Location = ResponseCacheLocation.None)]
public class PaymentController(CenterContext db, TuitionService tuition, PayOsGateway gateway, IMemoryCache cache) : Controller
{
    private async Task<Enrollment?> Own(int id)
    {
        int? user = int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out int account) ? account : null;
        bool guest = GuestCheckout.Allows(HttpContext, id);
        return await db.Enrollments.AsNoTracking().Where(e => e.Id == id &&
            ((e.AccountId != null && e.AccountId == user) || (e.AccountId == null && guest)))
            .Include(e => e.Class!).ThenInclude(c => c.Course).SingleOrDefaultAsync();
    }

    [Authorize, HttpGet("/hoc-phi")]
    public IActionResult Index() => Redirect("/hoc-vien#hoc-phi");

    [HttpGet("/thanh-toan/{id:int}")]
    public async Task<IActionResult> Detail(int id)
    {
        var row = await Own(id);
        if (row == null) return NotFound();
        var bill = await tuition.Current(id).SingleOrDefaultAsync();
        string? image = null;
        if (tuition.Enabled && row.Status != "Cancelled" && bill is { Status: "Pending" } && bill.ExpiresAt > DateTime.UtcNow)
        {
            // The local practice code contains text only. It is not a bank transfer instruction.
            string? payload = bill.IsDemo ? $"VINH LANGUAGES / DEMO / {bill.OrderCode} / KHONG CHUYEN TIEN" : bill.QrCode;
            if (!string.IsNullOrWhiteSpace(payload))
            {
                var bytes = PngByteQRCodeHelper.GetQRCode(payload, QRCodeGenerator.ECCLevel.M, 6);
                image = "data:image/png;base64," + Convert.ToBase64String(bytes);
            }
        }
        return View(new CheckoutPage(row, bill, image, tuition.Enabled, tuition.Demo));
    }

    [HttpPost("/thanh-toan/{id:int}/tao"), Microsoft.AspNetCore.RateLimiting.EnableRateLimiting("checkout")]
    public async Task<IActionResult> Create(int id)
    {
        if (await Own(id) == null) return NotFound();
        if (await tuition.Start(id) is string message) TempData["PaymentNotice"] = message;
        return RedirectToAction(nameof(Detail), new { id });
    }

    [HttpPost("/thanh-toan/{id:int}/mo-phong")]
    public async Task<IActionResult> Simulate(int id, long orderCode, string decision)
    {
        if (!tuition.Demo || await Own(id) == null) return NotFound();
        if (decision is not ("success" or "cancel")) return BadRequest();
        await tuition.Simulate(id, orderCode, decision == "success");
        return RedirectToAction(nameof(Detail), new { id });
    }

    [HttpPost("/thanh-toan/{id:int}/kiem-tra")]
    public async Task<IActionResult> Check(int id, bool poll = false)
    {
        if (await Own(id) == null) return NotFound();
        var bill = await tuition.Current(id).SingleOrDefaultAsync();
        string? message = null;
        if (tuition.Live && bill is { Status: "Pending" or "Review" } && !cache.TryGetValue($"sync:{bill.Id}", out _))
        {
            cache.Set($"sync:{bill.Id}", true, TimeSpan.FromSeconds(10));
            message = await tuition.Sync(bill);
        }
        if (poll)
        {
            var latest = await tuition.Current(id).SingleOrDefaultAsync();
            return Json(new {
                status = latest?.Status ?? "Cancelled", link = latest?.PaymentLinkId != null,
                orderCode = latest?.OrderCode.ToString(System.Globalization.CultureInfo.InvariantCulture),
                unavailable = !tuition.Live || (message != null && message != TuitionService.Verified)
            });
        }
        if (message != null) TempData["PaymentNotice"] = message;
        return RedirectToAction(nameof(Detail), new { id });
    }

    // No browser cookie grants permission here. Verify payOS's signed payload first.
    [AllowAnonymous, IgnoreAntiforgeryToken, HttpPost("/api/payments/payos/webhook"), RequestSizeLimit(65536)]
    public async Task<IActionResult> Webhook([FromBody] JsonElement body)
    {
        if (!tuition.Live) return NotFound();
        try
        {
            await tuition.Receive(gateway.VerifyWebhook(body));
            return Ok(new { success = true });
        }
        catch (PayOsException) { return BadRequest(); }
    }
}
