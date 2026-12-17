using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.ViewComponents;

public class BlogViewComponent(CenterContext db) : ViewComponent
{
    public async Task<IViewComponentResult> InvokeAsync(int? excludeId = null)
    {
        var articles = db.Blogs.AsNoTracking().Where(b => b.IsActive);
        if (excludeId.HasValue) articles = articles.Where(b => b.Id != excludeId.Value);
        return View(await articles.OrderByDescending(b => b.CreatedAt).ThenByDescending(b => b.Id).Take(3).ToListAsync());
    }
}
