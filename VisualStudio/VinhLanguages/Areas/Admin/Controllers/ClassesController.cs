using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
using System.Data;

namespace VinhLanguages.Areas.Admin.Controllers;

[Area("Admin"), Authorize(Roles="Admin")]
public class ClassesController(CenterContext db) : Controller
{
    private async Task Options()
    {
        ViewBag.Courses = new SelectList(await db.Courses.OrderBy(c=>c.Name).Select(c=>new {c.Id,c.Name}).ToListAsync(),"Id","Name");
        ViewBag.Teachers = new SelectList(await db.Teachers.OrderBy(t=>t.Name).Select(t=>new {t.Id,t.Name}).ToListAsync(),"Id","Name");
    }
    public async Task<IActionResult> Index(int? courseId, int page = 1)
    {
        await Options();
        var q = db.Classes.AsNoTracking().Where(c=>courseId==null || c.CourseId==courseId);
        ViewBag.Pages=Math.Max(1,((await q.CountAsync())+14)/15);
        int current=Math.Clamp(page,1,(int)ViewBag.Pages);
        ViewBag.Current=current;
        ViewBag.CourseId=courseId;
        ViewBag.Holds = await db.OccupiedSeats.Where(e => e.Status=="Pending")
            .GroupBy(e => e.ClassId).Select(g => new {Id=g.Key, Count=g.Count()}).ToDictionaryAsync(x=>x.Id,x=>x.Count);
        return View(await q.Include(c=>c.Course).Include(c=>c.Teacher).Include(c=>c.Enrollments)
            .OrderByDescending(c=>c.Id).Skip((current-1)*15).Take(15).ToListAsync());
    }
    [HttpGet]
    public async Task<IActionResult> Edit(int id=0)
    {
        await Options();
        var today = DateTime.UtcNow.AddHours(7).Date;
        if(id==0) return View(new SchoolClass {Capacity=18,StartDate=today.AddDays(7),EndDate=today.AddDays(91)});
        var row=await db.Classes.FindAsync(id);
        return row==null?NotFound():View(row);
    }
    [HttpPost]
    public async Task<IActionResult> Edit([Bind("Id,Name,TeacherId,CourseId,StartDate,EndDate,Schedule,Campus,Room,Capacity,IsActive")] SchoolClass value)
    {
        try { return await SaveClass(value); }
        catch (Exception error) when (DatabaseConflict.Concurrent(error) || DatabaseConflict.Duplicate(error))
        {
            ModelState.AddModelError("", "Mã lớp hoặc lịch học vừa thay đổi. Hãy kiểm tra thông tin và thử lại.");
            await Options();
            return View(value);
        }
    }

    private async Task<IActionResult> SaveClass(SchoolClass value)
    {
        await using var tx=await db.Database.BeginTransactionAsync(IsolationLevel.Serializable);
        if (value.EndDate<value.StartDate || value.Capacity is <1 or >500)
            ModelState.AddModelError("", "Kiểm tra ngày kết thúc và sĩ số từ 1 đến 500.");
        if(!await db.Courses.AnyAsync(c=>c.Id==value.CourseId) || !await db.Teachers.AnyAsync(t=>t.Id==value.TeacherId))
            ModelState.AddModelError("", "Chọn khóa học và giáo viên có trong hệ thống.");
        if(await db.Classes.AnyAsync(c=>c.Name==value.Name && c.Id!=value.Id))
            ModelState.AddModelError("Name","Mã lớp đã được dùng.");
        if(value.IsActive && await db.Classes.AnyAsync(c=>c.Id!=value.Id && c.IsActive &&
            c.StartDate<=value.EndDate && c.EndDate>=value.StartDate && c.Schedule==value.Schedule &&
            (c.TeacherId==value.TeacherId || (c.Campus==value.Campus && c.Room==value.Room))))
            ModelState.AddModelError("Schedule","Giáo viên hoặc phòng đã có lớp trong ca này.");
        if (value.Id!=0)
        {
            var row=await db.Classes.Include(c=>c.Enrollments).FirstOrDefaultAsync(c=>c.Id==value.Id);
            if (row==null) return NotFound();
            if (await db.OccupiedSeats.CountAsync(e=>e.ClassId==value.Id)>value.Capacity ||
                (row.Enrollments.Any(e=>e.Status!="Cancelled") && (row.CourseId!=value.CourseId || !value.IsActive)))
                ModelState.AddModelError("", "Lớp đã có đăng ký. Hãy giữ nguyên khóa học, trạng thái mở và đủ chỗ cho học viên.");
            db.Entry(row).CurrentValues.SetValues(value);
        }
        else db.Classes.Add(value);
        if(!ModelState.IsValid){await Options(); return View(value);}
        await db.SaveChangesAsync();
        await tx.CommitAsync();
        return RedirectToAction(nameof(Index));
    }
    [HttpPost]
    public async Task<IActionResult> Delete(int id)
    {
        var count=await db.Classes.Where(c=>c.Id==id && !c.Enrollments.Any()).ExecuteDeleteAsync();
        if (count==0) TempData["ClassIssue"]="Không thể xóa lớp đã có đăng ký.";
        return RedirectToAction(nameof(Index));
    }
}
