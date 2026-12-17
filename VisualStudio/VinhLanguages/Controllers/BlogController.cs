using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Controllers;

public record BlogIndex(List<Blog> Articles, List<string> Categories, string? Category,
    string? Query, int Page, int Pages);

public class BlogController(CenterContext db) : Controller
{
    [HttpGet("/tin-tuc")]
    public async Task<IActionResult> Index(string? category, string? q, int page = 1)
    {
        const int pageSize = 9;
        var articles = db.Blogs.AsNoTracking().Where(b => b.IsActive);
        var categories = await articles.Select(b => b.Category).Distinct().OrderBy(c => c).ToListAsync();
        if (!string.IsNullOrWhiteSpace(category)) articles = articles.Where(b => b.Category == category);
        q = q?.Trim();
        if (!string.IsNullOrWhiteSpace(q))
        {
            var term = q.ToLowerInvariant();
            articles = articles.Where(b => b.Title.ToLower().Contains(term) || b.Summary.ToLower().Contains(term));
        }
        int pages = Math.Max(1, (await articles.CountAsync() + pageSize - 1) / pageSize);
        page = Math.Clamp(page, 1, pages);
        var rows = await articles.OrderByDescending(b => b.CreatedAt).ThenByDescending(b => b.Id)
            .Skip((page - 1) * pageSize).Take(pageSize).ToListAsync();
        return View(new BlogIndex(rows, categories, category, q, page, pages));
    }

    [HttpGet("/tin-tuc/{slug}-{id:int}.html")]
    [HttpGet("/tin-tuc/{id:int}")]
    public async Task<IActionResult> Details(int id)
    {
        var article = await db.Blogs.AsNoTracking().Include(b => b.Author)
            .SingleOrDefaultAsync(b => b.Id == id && b.IsActive);
        return article is null ? NotFound() : View(article);
    }
}
