using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.Controllers;

[Area("Admin"), Authorize(Roles = "Admin"), AutoValidateAntiforgeryToken]
public class MenusController(CenterContext db) : Controller
{
    public async Task<IActionResult> Index()
    {
        var roots = await db.Menus.AsNoTracking().Where(m => m.ParentId == null)
            .Include(m => m.Children.OrderBy(c => c.SortOrder).ThenBy(c => c.Id))
            .OrderBy(m => m.SortOrder).ThenBy(m => m.Id).ToListAsync();
        return View(roots);
    }

    public async Task<IActionResult> Create() => await Editor(new Menu
    {
        Url = "/",
        SortOrder = Math.Min(await db.Menus.MaxAsync(m => (int?)m.SortOrder) ?? 0, 99998) + 1
    });

    [HttpPost]
    public Task<IActionResult> Create([Bind("Title,Url,ParentId,SortOrder,IsActive")] Menu input)
        => Save(input, null);

    public async Task<IActionResult> Edit(int id)
    {
        var item = await db.Menus.FindAsync(id);
        return item == null ? NotFound() : await Editor(item);
    }

    [HttpPost]
    public Task<IActionResult> Edit(int id, [Bind("Title,Url,ParentId,SortOrder,IsActive")] Menu input)
        => Save(input, id);

    private async Task<IActionResult> Editor(Menu item)
    {
        var roots = await db.Menus.AsNoTracking()
            .Where(m => m.ParentId == null && m.Id != item.Id)
            .OrderBy(m => m.SortOrder).ThenBy(m => m.Id).ToListAsync();
        ViewBag.Parents = new SelectList(roots, "Id", "Title", item.ParentId);
        return View(item);
    }

    private async Task<IActionResult> Save(Menu input, int? id)
    {
        input.Id = id ?? 0;
        if (!Url.IsLocalUrl(input.Url) || !input.Url.StartsWith('/') || input.Url.Any(char.IsWhiteSpace))
            ModelState.AddModelError(nameof(Menu.Url), "Dùng đường dẫn trong website, ví dụ /khoa-hoc.");
        if (input.SortOrder is < 0 or > 99999)
            ModelState.AddModelError(nameof(Menu.SortOrder), "Thứ tự phải từ 0 đến 99.999.");

        // The header supports a parent menu and one drop-down level.
        if (input.ParentId is int parent &&
            (parent == id || !await db.Menus.AnyAsync(m => m.Id == parent && m.ParentId == null) ||
             (id.HasValue && await db.Menus.AnyAsync(m => m.ParentId == id))))
            ModelState.AddModelError(nameof(Menu.ParentId), "Chỉ mục chưa có mục con mới được đặt dưới một mục chính khác.");
        if (!ModelState.IsValid) return await Editor(input);

        input.Title = input.Title.Trim();
        if (id == null) db.Menus.Add(input);
        else
        {
            var current = await db.Menus.FindAsync(id.Value);
            if (current == null) return NotFound();
            db.Entry(current).CurrentValues.SetValues(input);
        }
        try { await db.SaveChangesAsync(); }
        catch (DbUpdateException)
        {
            ModelState.AddModelError("", "Không thể lưu. Hãy kiểm tra mục cha và thử lại.");
            return await Editor(input);
        }
        TempData["EditorNotice"] = id == null ? "Đã thêm mục điều hướng." : "Đã cập nhật mục điều hướng.";
        return RedirectToAction(nameof(Index));
    }

    public async Task<IActionResult> Delete(int id)
    {
        var item = await db.Menus.AsNoTracking().Include(m => m.Children).SingleOrDefaultAsync(m => m.Id == id);
        return item == null ? NotFound() : View(item);
    }

    [HttpPost, ActionName("Delete")]
    public async Task<IActionResult> DeleteConfirmed(int id)
    {
        var item = await db.Menus.Include(m => m.Children).SingleOrDefaultAsync(m => m.Id == id);
        if (item == null) return NotFound();
        if (item.Children.Count > 0) return View("Delete", item);
        db.Menus.Remove(item);
        try { await db.SaveChangesAsync(); }
        catch (DbUpdateException)
        {
            ModelState.AddModelError("", "Mục này đang được sử dụng. Hãy kiểm tra các mục con.");
            return View("Delete", item);
        }
        TempData["EditorNotice"] = "Đã xóa mục điều hướng.";
        return RedirectToAction(nameof(Index));
    }
}
