using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
using VinhLanguages.Services;

namespace VinhLanguages.Areas.Admin.Controllers;

[Area("Admin"), Authorize(Roles = "Admin"), ResponseCache(NoStore = true, Location = ResponseCacheLocation.None)]
public class PaymentsController(CenterContext db, TuitionService tuition) : Controller
{
    public async Task<IActionResult> Index(string? q, int? enrollmentId, string? status, int page = 1)
    {
        var rows = db.Payments.AsNoTracking().AsQueryable();
        if (enrollmentId.HasValue) rows = rows.Where(p => p.EnrollmentId == enrollmentId);
        if (status is "Paid" or "Cancelled" or "Review" or "Pending") rows = rows.Where(p => p.Status == status);
        if (!string.IsNullOrWhiteSpace(q))
        {
            q = q.Trim();
            long.TryParse(q, out long order);
            var term = q.ToLowerInvariant();
            rows = rows.Where(p => p.OrderCode == order || p.Enrollment!.FullName.ToLower().Contains(term) || p.Enrollment.Email.Contains(term));
        }
        ViewBag.Search = q;
        ViewBag.Filter = status;
        ViewBag.EnrollmentId = enrollmentId;
        ViewBag.Live = tuition.Live;
        ViewBag.Demo = tuition.Demo;
        ViewBag.Pages = Math.Max(1, (await rows.CountAsync() + 19) / 20);
        page = Math.Clamp(page, 1, (int)ViewBag.Pages);
        ViewBag.Page = page;
        ViewBag.Paid = await rows.Where(p => !p.IsDemo && p.Status == "Paid").SumAsync(p => (long)p.Amount);
        return View(await rows.Include(p => p.Enrollment!).ThenInclude(e => e.Class)
            .OrderByDescending(p => p.Id).Skip((page - 1) * 20).Take(20).ToListAsync());
    }

    [HttpPost]
    public async Task<IActionResult> Sync(int id)
    {
        var bill = await db.Payments.AsNoTracking().SingleOrDefaultAsync(p => p.Id == id && !p.IsDemo);
        if (!tuition.Live || bill == null) return NotFound();
        TempData["PaymentNotice"] = await tuition.Sync(bill);
        return RedirectToAction(nameof(Index), new { enrollmentId = bill.EnrollmentId });
    }
}
