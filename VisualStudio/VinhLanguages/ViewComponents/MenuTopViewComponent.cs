using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
namespace VinhLanguages.ViewComponents;

public class MenuTopViewComponent(CenterContext db) : ViewComponent
{
    public async Task<IViewComponentResult> InvokeAsync()
    {
        var menus = await db.Menus.AsNoTracking().Where(m=>m.IsActive)
            .OrderBy(m=>m.SortOrder).ThenBy(m=>m.Id).ToListAsync();
        return View(menus.Where(m=>Url.IsLocalUrl(m.Url)).ToList());
    }
}