using System.Security.Claims;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
using VinhLanguages.ViewModels;

namespace VinhLanguages.Controllers;

public class ContactController(CenterContext db) : Controller
{
    [HttpGet("/lien-he")]
    public IActionResult Index() => View(new ContactInput
    {
        FullName = User.Identity?.Name ?? "",
        Email = User.FindFirstValue(ClaimTypes.Email) ?? "",
        Phone = User.FindFirstValue(ClaimTypes.MobilePhone) ?? ""
    });

    // The same form also works with JavaScript disabled.
    [HttpPost("/Contact/Create")]
    public async Task<IActionResult> Create(ContactInput input)
    {
        var ajax = Request.Headers["X-Requested-With"] == "XMLHttpRequest";
        if (ModelState.IsValid)
        {
            var contact = new Contact
            {
                FullName = input.FullName.Trim(),
                Phone = input.Phone,
                Email = input.Email.Trim().ToLowerInvariant(),
                Subject = input.Subject?.Trim() ?? "",
                Message = input.Message.Trim()
            };
            try
            {
                db.Contacts.Add(contact);
                await db.SaveChangesAsync();
                const string message = "Đã gửi lời nhắn. Trung tâm sẽ liên hệ với bạn qua điện thoại hoặc email.";
                if (ajax) return Json(new { status = true, message });
                TempData["ContactNotice"] = message;
                return RedirectToAction(nameof(Index));
            }
            catch (DbUpdateException)
            {
                ModelState.AddModelError("", "Chưa thể lưu lời nhắn. Vui lòng thử lại sau.");
            }
        }

        if (ajax) return BadRequest(new
        {
            status = false,
            message = string.Join(" ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage))
        });
        return View(nameof(Index), input);
    }
}
