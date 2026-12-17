using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Security.Claims;
using VinhLanguages.Models;

namespace VinhLanguages.Controllers;

public record ClassListing(int Id, string Name, Course Course, string Teacher, DateTime StartDate,
    string Schedule, string Campus, string Room, int Capacity, int Remaining);
public record ClassPage(List<ClassListing> Rows, List<Category> Languages, List<string> Campuses,
    string? Language, string? Campus, DateTime? Start, int? Budget, bool OnlyOpen, int Page, int Pages, int Total);
public record QuizPage(List<Category> Languages, Category? Language, List<Question> Questions);
public record ScorePage(int Score, int Total, string Level, string Language, Course? Course);
public class SchoolController(CenterContext db) : Controller
{
    [HttpGet("/khong-du-quyen")]
    public IActionResult Denied() => StatusCode(403,"Tài khoản này không có quyền quản trị.");

    [HttpGet("/giao-vien")]
    public async Task<IActionResult> Teachers() => View(await db.Teachers.AsNoTracking().OrderBy(x=>x.Id).ToListAsync());

    [HttpGet("/lich-khai-giang")]
    public async Task<IActionResult> Schedule(string? language, string? campus, DateTime? start,
        int? budget, bool onlyOpen = false, int page = 1)
    {
        var today = DateTime.UtcNow.AddHours(7).Date;
        var query = db.Classes.AsNoTracking().Where(c => c.IsActive && c.Course!.IsActive && c.StartDate >= today);
        var campuses = await query.Select(c => c.Campus).Distinct().OrderBy(c => c).ToListAsync();
        var languages = await db.Categories.AsNoTracking().OrderBy(x => x.Id).ToListAsync();
        if (!string.IsNullOrEmpty(language)) query = query.Where(c => c.Course!.Category!.Code == language);
        if (!string.IsNullOrEmpty(campus)) query = query.Where(c => c.Campus == campus);
        if (start.HasValue) query = query.Where(c => c.StartDate >= start.Value.Date);
        if (budget is >= 0) query = query.Where(c => c.Course!.Tuition <= budget);
        if (onlyOpen) query = query.Where(c => db.OccupiedSeats.Count(e => e.ClassId == c.Id) < c.Capacity);
        int total = await query.CountAsync();
        int pages = Math.Max(1, (total + 11) / 12);
        page = Math.Clamp(page, 1, pages);
        var rows = await query.OrderBy(x => x.StartDate).ThenBy(x => x.Id)
            .Skip((page - 1) * 12).Take(12)
            .Select(c => new ClassListing(c.Id, c.Name, c.Course!, c.Teacher!.Name, c.StartDate, c.Schedule,
                c.Campus, c.Room, c.Capacity, c.Capacity - db.OccupiedSeats.Count(e => e.ClassId == c.Id)))
            .ToListAsync();
        return View(new ClassPage(rows, languages, campuses, language, campus, start, budget, onlyOpen, page, pages, total));
    }

    [HttpGet("/kiem-tra")]
    public async Task<IActionResult> Quiz(string? language)
    {
        var languages = await db.Categories.AsNoTracking().OrderBy(c=>c.Id).ToListAsync();
        var selected = languages.FirstOrDefault(c=>c.Code==language);
        var questions = selected==null ? [] : await db.Questions.AsNoTracking()
            .Where(q=>q.CategoryId==selected.Id).OrderBy(q=>q.Id).ToListAsync();
        return View(new QuizPage(languages, selected, questions));
    }

    [HttpPost("/kiem-tra")]
    public async Task<IActionResult> Grade(int categoryId, int[] answers)
    {
        var category = await db.Categories.FindAsync(categoryId);
        if (category == null) return NotFound();
        var questions = await db.Questions.AsNoTracking().Where(x=>x.CategoryId==categoryId).OrderBy(x=>x.Id).ToListAsync();
        if (!ModelState.IsValid || answers.Length==0 || answers.Length!=questions.Count || answers.Any(a=>a<0 || a>3))
            return BadRequest("Vui lòng trả lời đủ các câu hỏi.");
        var pairs = questions.Zip(answers, (q,a)=>new { q.Level, Correct=q.Answer==a }).ToList();
        var levels=pairs.GroupBy(p=>p.Level).ToList();
        // Mỗi bậc có ba câu. Tiến lên một bậc nếu trả lời đúng ít nhất hai câu ở bậc hiện tại.
        var level=levels[Math.Min(levels.Count-1,levels.TakeWhile(g=>g.Count(x=>x.Correct)>=2).Count())].Key;
        var today=DateTime.UtcNow.AddHours(7).Date;
        var courses=await db.Courses.AsNoTracking().Where(c=>c.CategoryId==categoryId && c.IsActive)
            .Include(c=>c.Classes.Where(s=>s.IsActive && s.StartDate>=today))
            .ThenInclude(s=>s.Enrollments.Where(e=>db.OccupiedSeats.Any(t=>t.Id==e.Id))).OrderBy(c=>c.Id).ToListAsync();
        static string Normalize(string s)=>s.Replace(" ", "").Replace('–','-').ToUpperInvariant();
        var course=courses.Where(c=>Normalize(c.Level).Contains(Normalize(level)))
            .OrderByDescending(c=>c.Classes.Any(s=>s.Enrollments.Count<s.Capacity))
            .ThenByDescending(c=>Normalize(c.Level)==Normalize(level))
            .ThenBy(c=>c.Name.Contains("trẻ em",StringComparison.OrdinalIgnoreCase))
            .FirstOrDefault();
        int score=pairs.Count(x=>x.Correct);
        if(int.TryParse(User.FindFirstValue(ClaimTypes.NameIdentifier),out var id))
        {
            db.Results.Add(new TestResult {AccountId=id,CategoryId=categoryId,CourseId=course?.Id,Level=level,Score=score,Total=pairs.Count});
            await db.SaveChangesAsync();
        }
        return View("Score",new ScorePage(score,pairs.Count,level,category.Name,course));
    }
}
