using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Controllers;

public record CourseIndex(List<Course> Courses, List<Category> Categories, List<string> Levels,
    string? Language, string? Level, string? Query, int Total, int Page, int Pages);
public record ClassOption(int Id, string Name, string Teacher, DateTime StartDate,
    string Schedule, string Campus, string Room, int Available);
public record CourseDetails(Course Course, List<ClassOption> Classes);

public class CoursesController(CenterContext db) : Controller
{
    [HttpGet("/khoa-hoc")]
    public async Task<IActionResult> Index(string? language, string? level, string? q, int page = 1)
    {
        const int pageSize = 9;
        var categories = await db.Categories.AsNoTracking().Where(c => c.Courses.Any(o => o.IsActive))
            .OrderBy(c => c.Id).ToListAsync();
        var courses = db.Courses.AsNoTracking().Where(c => c.IsActive);
        if (!string.IsNullOrWhiteSpace(language))
            courses = courses.Where(c => c.Category!.Code == language);
        var levels = await courses.Select(c => c.Level).Distinct().OrderBy(l => l).ToListAsync();
        if (levels.Contains(level ?? ""))
            courses = courses.Where(c => c.Level == level);
        else level = null;
        q = q?.Trim();
        if (!string.IsNullOrWhiteSpace(q))
        {
            var term = q.ToLowerInvariant();
            courses = courses.Where(c => c.Name.ToLower().Contains(term) || c.Description.ToLower().Contains(term));
        }
        int total = await courses.CountAsync();
        int pages = Math.Max(1, (total + pageSize - 1) / pageSize);
        page = Math.Clamp(page, 1, pages);
        var rows = await courses.Include(c => c.Category)
            .OrderByDescending(c => c.IsFeatured).ThenBy(c => c.Id)
            .Skip((page - 1) * pageSize).Take(pageSize).ToListAsync();
        return View(new CourseIndex(rows, categories, levels, language, level, q, total, page, pages));
    }

    [HttpGet("/khoa-hoc/{slug}-{id:int}.html")]
    [HttpGet("/khoa-hoc/{id:int}")]
    public async Task<IActionResult> Details(int id)
    {
        var course = await db.Courses.AsNoTracking().Include(c => c.Category).Include(c => c.Teacher)
            .Include(c => c.Images.OrderBy(i => i.Id)).SingleOrDefaultAsync(c => c.Id == id && c.IsActive);
        if (course is null) return NotFound();
        var today = DateTime.UtcNow.AddHours(7).Date;
        var classes = await db.Classes.AsNoTracking()
            .Where(c => c.IsActive && c.CourseId == id && c.StartDate >= today)
            .OrderBy(c => c.StartDate).ThenBy(c => c.Id)
            .Select(c => new ClassOption(c.Id, c.Name, c.Teacher!.Name, c.StartDate, c.Schedule,
                c.Campus, c.Room, c.Capacity - db.OccupiedSeats.Count(e => e.ClassId == c.Id)))
            .ToListAsync();
        return View(new CourseDetails(course, classes));
    }
}
