using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.Controllers;

public record AdminPoint(string Label, int Count);
public record AdminOverview(
    DateTime Today, int? Year, int Students, int Courses, int Pending, int Unread,
    int Applicants, int Unsettled, List<AdminPoint> Activity, List<AdminPoint> Campuses,
    List<Enrollment> Recent);

[Area("Admin"), Authorize(Roles = "Admin")]
[ResponseCache(NoStore = true, Location = ResponseCacheLocation.None)]
public class HomeController(CenterContext db) : Controller
{
    public async Task<IActionResult> Index(int? year)
    {
        var today = DateTime.UtcNow.AddHours(7).Date;
        if (year < today.Year - 2 || year > today.Year) year = null;
        var classes = db.Classes.AsNoTracking().Where(c => c.IsActive && c.Course!.IsActive);
        var campuses = await classes.GroupBy(c => c.Campus)
            .Select(g => new { Name = g.Key, Count = g.Count() })
            .OrderByDescending(c => c.Count).ThenBy(c => c.Name).ToListAsync();

        List<AdminPoint> activity;
        if (year.HasValue)
        {
            // Enrollment timestamps use UTC. Both year boundaries and monthly buckets use Vietnam time.
            var from = new DateTime(year.Value, 1, 1).AddHours(-7);
            var to = from.AddYears(1);
            var monthly = await db.Enrollments.Where(e => e.CreatedAt >= from && e.CreatedAt < to)
                .GroupBy(e => e.CreatedAt.AddHours(7).Month)
                .Select(g => new { Month = g.Key, Count = g.Count() }).ToDictionaryAsync(g => g.Month, g => g.Count);
            activity = Enumerable.Range(1, 12)
                .Select(m => new AdminPoint($"T{m}", monthly.GetValueOrDefault(m))).ToList();
        }
        else
        {
            var openings = await classes.Where(c => c.StartDate >= today)
                .GroupBy(c => c.StartDate.Date).Select(g => new { Date = g.Key, Count = g.Count() })
                .OrderBy(g => g.Date).Take(10).ToListAsync();
            activity = openings.Select(g => new AdminPoint(g.Date.ToString("dd/MM"), g.Count)).ToList();
        }

        var overview = new AdminOverview(today, year,
            await db.Accounts.CountAsync(x => x.Role == "Student"),
            await db.Courses.CountAsync(c => c.IsActive),
            await db.Enrollments.CountAsync(e => e.Status == "Pending"),
            await db.Contacts.CountAsync(c => !c.IsRead),
            await db.TeacherApplications.CountAsync(a => a.Status == "submitted" || a.Status == "review"),
            await db.Payments.CountAsync(p => !p.IsDemo && (p.Status == "Review" || p.Status == "Pending")),
            activity, campuses.Select(g => new AdminPoint(g.Name, g.Count)).ToList(),
            await db.Enrollments.AsNoTracking().Include(e => e.Class)
                .OrderByDescending(e => e.CreatedAt).ThenByDescending(e => e.Id).Take(6).ToListAsync());
        return View(overview);
    }
}