using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.Controllers;

[Area("Admin"), Authorize(Roles = "Admin")]
public class ContactsController(CenterContext db) : Controller
{
    public async Task<IActionResult> Index(bool unread = false)
    {
        ViewBag.Unread = unread;
        return View(await db.Contacts.AsNoTracking()
            .Where(c => !unread || !c.IsRead)
            .OrderBy(c => c.IsRead).ThenByDescending(c => c.CreatedAt).ToListAsync());
    }

    [HttpPost]
    public async Task<IActionResult> MarkRead(int id, bool unread = false)
    {
        var contact = await db.Contacts.FindAsync(id);
        if (contact == null) return NotFound();
        contact.IsRead = true;
        await db.SaveChangesAsync();
        TempData["ContactNotice"] = "Đã đánh dấu đã đọc.";
        return RedirectToAction(nameof(Index), new { unread });
    }
}
