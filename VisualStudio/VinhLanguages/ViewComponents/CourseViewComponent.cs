using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.ViewComponents;

public class CourseViewComponent(CenterContext db) : ViewComponent
{
    public async Task<IViewComponentResult> InvokeAsync(
        string group, string? language = null, int? relatedId = null, int? categoryId = null)
    {
        var courses = db.Courses.AsNoTracking().Include(c => c.Category).Where(c => c.IsActive);
        if (language != null) courses = courses.Where(c => c.Category!.Code == language);
        var selected = group switch
        {
            "new" => courses.OrderByDescending(c => c.CreatedAt).ThenByDescending(c => c.Id).Take(6),
            "related" => courses.Where(c => c.Id != relatedId)
                .OrderByDescending(c => c.CategoryId == categoryId)
                .ThenByDescending(c => c.IsFeatured).ThenBy(c => c.Id).Take(3),
            _ => courses.OrderByDescending(c => c.IsFeatured).ThenBy(c => c.Id).Take(3)
        };
        return View(await selected.ToListAsync());
    }
}
