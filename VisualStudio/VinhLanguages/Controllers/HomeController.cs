using System.Diagnostics;
using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
using VinhLanguages.Utilities;

namespace VinhLanguages.Controllers;

public record HomePage(List<Category> Categories, string? Language, int CourseCount, int TeacherCount);

public class HomeController(CenterContext db) : Controller
{
    [HttpGet("/")]
    [HttpGet("/Home/Index")]
    public async Task<IActionResult> Index(string? language)
    {
        var categories = await db.Categories.AsNoTracking()
            .Where(c => c.Courses.Any(course => course.IsActive)).OrderBy(c => c.Id).ToListAsync();
        language = categories.FirstOrDefault(c => c.Code == language)?.Code;
        return View(new HomePage(categories, language,
            await db.Courses.CountAsync(c => c.IsActive), await db.Teachers.CountAsync()));
    }

    [HttpGet("/gioi-thieu")]
    public IActionResult About() => View();

    [Authorize, HttpPost("/phan-hoi"), ValidateAntiForgeryToken]
    public async Task<IActionResult> Review(int? courseId, int? blogId, string? content, int stars = 5)
    {
        if (!ModelState.IsValid || courseId.HasValue == blogId.HasValue) return BadRequest();
        if (!int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out var accountId)) return Challenge();
        var author = await db.Accounts.AsNoTracking().FirstOrDefaultAsync(a => a.Id == accountId && a.IsActive);
        if (author is null) return Forbid();

        string destination;
        if (courseId.HasValue)
        {
            var course = await db.Courses.AsNoTracking().FirstOrDefaultAsync(c => c.Id == courseId && c.IsActive);
            if (course is null) return NotFound();
            destination = Function.CourseLink(course);
        }
        else
        {
            var blog = await db.Blogs.AsNoTracking().FirstOrDefaultAsync(b => b.Id == blogId && b.IsActive);
            if (blog is null) return NotFound();
            destination = Function.BlogLink(blog);
        }
        content = content?.Trim();
        if (string.IsNullOrEmpty(content) || content.Length > 2000 || stars is < 1 or > 5)
            TempData["ReviewError"] = "Nội dung cần có từ 1 đến 2.000 ký tự. Vui lòng kiểm tra lại.";
        else
        {
            db.Reviews.Add(new Review
            {
                AccountId = accountId, FullName = author.FullName, Content = content,
                CourseId = courseId, BlogId = blogId, Stars = courseId.HasValue ? stars : 5
            });
            await db.SaveChangesAsync();
            TempData["ReviewSuccess"] = "Cảm ơn bạn đã chia sẻ!";
        }
        return LocalRedirect(destination + "#phan-hoi");
    }

    [Route("/loi")]
    [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
    public IActionResult Error()
    {
        return View(new ErrorViewModel { RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier });
    }
}
