using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.ViewComponents;

public record Discussion(int? CourseId, int? BlogId, List<Review> Reviews);

public class ReviewViewComponent(CenterContext db) : ViewComponent
{
    public async Task<IViewComponentResult> InvokeAsync(int? courseId = null, int? blogId = null)
    {
        var list = await db.Reviews.AsNoTracking()
            .Where(r => r.IsActive && r.CourseId == courseId && r.BlogId == blogId)
            .OrderByDescending(r => r.CreatedAt).ThenByDescending(r => r.Id).ToListAsync();
        return View(new Discussion(courseId, blogId, list));
    }
}
