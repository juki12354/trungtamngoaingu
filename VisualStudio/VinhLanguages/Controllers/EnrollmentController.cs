using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
using VinhLanguages.ViewModels;
using VinhLanguages.Services;

namespace VinhLanguages.Controllers;

public class EnrollmentController(CenterContext db, TuitionService tuition) : Controller
{
    private static DateTime Today => DateTime.UtcNow.AddHours(7).Date;

    private IQueryable<ClassChoice> Available(int? classId = null)
    {
        var today = Today;
        return db.Classes.AsNoTracking()
            .Where(c => classId == null || c.Id == classId)
            .Where(c => c.IsActive && c.Course!.IsActive && c.StartDate >= today)
            .Where(c => db.OccupiedSeats.Count(e => e.ClassId == c.Id) < c.Capacity)
            .Select(c => new ClassChoice(c.Id, c.CourseId, c.Course!.Name, c.Name,
                c.Teacher!.Name, c.StartDate, c.Schedule, c.Campus, c.Room, c.Course.Tuition,
                c.Capacity - db.OccupiedSeats.Count(e => e.ClassId == c.Id),
                c.Course.Category!.Name, c.Course.Image));
    }

    // The form already needs all available slots. Sort after projection to avoid
    // a large memory grant on local SQL Express for the multi-table query.
    private async Task<List<ClassChoice>> Choices() =>
        (await Available().ToListAsync()).OrderBy(c => c.CourseName)
            .ThenBy(c => c.Start).ThenBy(c => c.Schedule).ToList();

    [HttpGet("/dang-ky")]
    public async Task<IActionResult> Index(int? classId)
    {
        var options = await Choices();
        if (classId.HasValue && !options.Any(c => c.Id == classId))
        {
            classId = null;
            ModelState.AddModelError("", "Lớp vừa chọn đã đủ chỗ hoặc ngừng nhận đăng ký. Hãy chọn lớp khác.");
        }
        return View(new EnrollmentInput
        {
            ClassId = classId,
            Classes = options,
            Email = User.FindFirstValue(ClaimTypes.Email) ?? "",
            FullName = User.Identity?.Name ?? "",
            Phone = User.FindFirstValue(ClaimTypes.MobilePhone) ?? ""
        });
    }

    [HttpPost("/dang-ky"), Microsoft.AspNetCore.RateLimiting.EnableRateLimiting("checkout")]
    public async Task<IActionResult> Index(EnrollmentInput input)
    {
        if (input.Birthday > Today)
            ModelState.AddModelError(nameof(input.Birthday), "Ngày sinh không thể ở tương lai.");
        if (User.Identity?.IsAuthenticated == true)
        {
            input.Email = User.FindFirstValue(ClaimTypes.Email)!;
            ModelState.Remove(nameof(input.Email));
        }

        if (ModelState.IsValid)
        {
            var selected = await Available(input.ClassId).SingleOrDefaultAsync();
            if (selected == null)
                ModelState.AddModelError(nameof(input.ClassId), "Lớp đã đủ chỗ hoặc ngừng nhận đăng ký. Hãy chọn lớp khác.");
            else
            {
                var enrollment = new Enrollment
                {
                    AccountId = int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out var id) ? id : null,
                    FullName = input.FullName.Trim(),
                    Email = input.Email.Trim().ToLowerInvariant(),
                    Birthday = input.Birthday?.Date,
                    Phone = input.Phone,
                    Note = input.Note?.Trim() ?? "",
                    ClassId = selected.Id,
                    Tuition = selected.Tuition
                };
                try
                {
                    // Filtered unique indexes also catch simultaneous submissions.
                    db.Enrollments.Add(enrollment);
                    await db.SaveChangesAsync();
                    TempData["EnrollmentNotice"] =
                        $"Đăng ký thành công! Mã đăng ký #{enrollment.Id} · {selected.ClassName}. Trung tâm sẽ xác nhận và thông báo lịch học.";
                    if (tuition.Enabled && enrollment.Tuition > 0)
                    {
                        if (!enrollment.AccountId.HasValue) GuestCheckout.Grant(HttpContext, enrollment.Id);
                        if (await tuition.Start(enrollment.Id) is string issue) TempData["PaymentNotice"] = issue;
                        return Redirect($"/thanh-toan/{enrollment.Id}");
                    }
                    return enrollment.AccountId.HasValue
                        ? RedirectToAction(nameof(Student))
                        : RedirectToAction(nameof(Index));
                }
                catch (DbUpdateException e) when (DatabaseConflict.Duplicate(e))
                {
                    ModelState.AddModelError(nameof(input.ClassId), "Bạn đã đăng ký lớp này. Hãy chọn lớp khác hoặc liên hệ trung tâm để kiểm tra.");
                }
            }
        }
        input.Classes = await Choices();
        return View(input);
    }

    [Authorize, HttpGet("/hoc-vien")]
    public async Task<IActionResult> Student()
    {
        if (!int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier), out var accountId)) return Challenge();
        var rows = await db.Enrollments.AsNoTracking()
            .Where(e => e.AccountId == accountId)
            .Include(e => e.Payments.Where(p => p.IsDemo == tuition.Demo && p.Status != "Cancelled"))
            .AsSplitQuery()
            .Include(e => e.Class!).ThenInclude(c => c.Course)
            .Include(e => e.Class!).ThenInclude(c => c.Teacher)
            .OrderBy(e => e.Class!.StartDate).ThenByDescending(e => e.Id)
            .ToListAsync();
        var results = await db.Results.AsNoTracking()
            .Where(r => r.AccountId == accountId)
            .Include(r => r.Category)
            .Include(r => r.Course)
            .OrderByDescending(r => r.CreatedAt)
            .ToListAsync();
        return View(new StudentOverview(rows, results));
    }
}
