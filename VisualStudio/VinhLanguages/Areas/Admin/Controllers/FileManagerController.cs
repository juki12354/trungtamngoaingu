using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.Controllers;

[Area("Admin"), Authorize(Roles = "Admin")]
public class FileManagerController(CenterContext db, IWebHostEnvironment env) : Controller
{
    [HttpGet("/Admin/file-manager")]
    public async Task<IActionResult> Index() => View(await CourseFiles.AllAsync(db, env.WebRootPath, false));
}
