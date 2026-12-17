using System.Security.Claims;
using System.Text.Json;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.Controllers;

[Area("Admin"), Authorize(Roles = "Admin")]
[ResponseCache(NoStore = true, Location = ResponseCacheLocation.None)]
public class RecruitmentController(CenterContext db) : Controller
{
    private int ReviewerId => int.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);

    [HttpGet]
    public async Task<IActionResult> Index(int? categoryId, string? status, int page = 1)
    {
        const int size = 25;
        var rows = db.TeacherApplications.AsNoTracking().AsQueryable();
        if (categoryId.HasValue) rows = rows.Where(a => a.CategoryId == categoryId);
        if (!string.IsNullOrEmpty(status)) rows = rows.Where(a => a.Status == status);
        int count = await rows.CountAsync(), pages = Math.Max(1, (count + size - 1) / size);
        page = Math.Clamp(page, 1, pages);
        var list = await rows.OrderByDescending(a => a.Id).Include(a => a.Category)
            .Skip((page - 1) * size).Take(size).ToListAsync();
        return View(new RecruitmentList(list, await RecruitmentLanguage.Load(db), categoryId, status, page, pages, count));
    }

    [HttpGet]
    public async Task<IActionResult> Details(int id)
    {
        var app = await db.TeacherApplications.AsNoTracking().Include(a => a.Category)
            .SingleOrDefaultAsync(a => a.Id == id);
        if (app == null) return NotFound();
        var exams = await db.TeacherAssessments.AsNoTracking().Include(e => e.Category)
            .Where(e => e.ApplicationId == id).OrderByDescending(e => e.Id).ToListAsync();
        return View(new RecruitmentReview(app, exams, await RecruitmentLanguage.Load(db), ReviewerId != app.AccountId));
    }

    private IActionResult Back(int id, string message, bool success = false)
    {
        TempData[success ? "ReviewNotice" : "ReviewError"] = message;
        return RedirectToAction(nameof(Details), new { id });
    }

    private Task<TeacherAssessment?> Latest(int id) => db.TeacherAssessments
        .Where(e => e.ApplicationId == id).OrderByDescending(e => e.Id).FirstOrDefaultAsync();

    private async Task<IActionResult> Save(TeacherApplication app, string message)
    {
        app.UpdatedAt = DateTime.UtcNow;
        try { await db.SaveChangesAsync(); }
        catch (DbUpdateConcurrencyException) { return Back(app.Id, "Hồ sơ vừa thay đổi. Vui lòng kiểm tra lại thông tin."); }
        return Back(app.Id, message, true);
    }

    [HttpPost]
    public async Task<IActionResult> Assign(int id, [FromForm] AssignInput input)
    {
        var app = await db.TeacherApplications.FindAsync(id);
        if (app == null) return NotFound();
        if (ReviewerId == app.AccountId) return Forbid();
        if (app.Closed || input.Version != Convert.ToBase64String(app.Version))
            return Back(id, "Hồ sơ đã đóng hoặc vừa được cập nhật. Hãy xem lại trước khi giao đề.");
        if (!input.CvVerified) return Back(id, "Cần xác nhận đã đối chiếu CV và chứng chỉ.");
        if (!ModelState.IsValid || input.Basis.Trim().Length < 15 ||
            input.LessonTask?.Trim().Length < 30 || input.FeedbackTask?.Trim().Length < 30)
            return Back(id, "Ghi căn cứ giao đề ít nhất 15 ký tự. Đề tự luận tùy chỉnh cần ít nhất 30 ký tự mỗi câu.");
        var previous = await Latest(id);
        if (previous != null && (input.Reason?.Trim().Length ?? 0) < 10)
            return Back(id, "Ghi lý do giao lại đề ít nhất 10 ký tự.");

        var language = await db.Categories.FindAsync(input.CategoryId);
        if (language == null) return Back(id, "Không tìm thấy ngôn ngữ.");
        // Lấy cấp độ QTV xác nhận từ CV và tối đa hai bậc liền trước theo thứ tự đề gốc.
        var bank = await db.Questions.AsNoTracking().Where(q => q.CategoryId == input.CategoryId)
            .OrderBy(q => q.Id).ToListAsync();
        var groups = bank.GroupBy(q => q.Level).ToList();
        int index = groups.FindIndex(g => g.Key == input.Level);
        if (index < 0) return Back(id, "Cấp độ không thuộc ngôn ngữ đã chọn.");
        var questions = groups.Take(index + 1).TakeLast(3)
            .SelectMany(g => g.Select((q, i) => ExamItem.From(q, i))).ToArray();
        string target = $"{language.Name} {input.Level}";
        var exam = new TeacherAssessment
        {
            ApplicationId = id, CreatedBy = ReviewerId, CategoryId = language.Id, Level = input.Level,
            Basis = input.Basis.Trim(), Reason = input.Reason?.Trim() ?? "",
            Questions = JsonSerializer.Serialize(questions), Total = questions.Length,
            LessonTask = input.LessonTask?.Trim() ??
                $"Viết bằng {language.Name}. Chọn một điểm ngữ pháp hoặc từ vựng ở trình độ {input.Level}. Giải thích bằng ví dụ đúng và sai. Dựa vào kinh nghiệm trong CV, hãy thiết kế một tiết dạy 20 phút cho lớp {target}, nêu mục tiêu, hoạt động và cách đánh giá.",
            FeedbackTask = input.FeedbackTask?.Trim() ??
                $"Viết bằng {language.Name}. Chọn hai lỗi thường gặp của học viên {target}. Giải thích nguyên nhân, viết lời phản hồi sửa lỗi và đề xuất một hoạt động luyện tập có cách đo tiến bộ."
        };
        if (previous != null) previous.Status = "superseded";
        db.TeacherAssessments.Add(exam);
        app.Status = "test_assigned";
        app.ReviewedBy = null;
        app.ReviewedAt = null;
        app.Feedback = app.InternalNote = "";
        app.LanguageUse = app.LessonPlanning = app.FeedbackSkill = null;
        return await Save(app, $"Đã giao đề {target} gồm {questions.Length} câu trắc nghiệm và 2 bài tự luận.");
    }

    [HttpPost]
    public async Task<IActionResult> Review(int id, [FromForm] ReviewInput input)
    {
        var app = await db.TeacherApplications.FindAsync(id);
        if (app == null) return NotFound();
        if (ReviewerId == app.AccountId) return Forbid();
        if (app.Closed || input.Version != Convert.ToBase64String(app.Version))
            return Back(id, "Hồ sơ đã đóng hoặc vừa được cập nhật. Vui lòng kiểm tra lại.");
        if (!input.CvVerified) return Back(id, "Cần xác nhận đã đối chiếu CV và chứng chỉ.");
        if (!ModelState.IsValid || input.Decision is not ("review" or "approved" or "rejected") ||
            input.Feedback.Trim().Length < 10)
            return Back(id, "Kiểm tra lại điểm, quyết định và phản hồi cho ứng viên từ 10 ký tự.");
        var exam = await Latest(id);
        if (exam?.Status == "submitted" && app.Status == "review")
        {
            if (input.LanguageUse == null || input.LessonPlanning == null || input.FeedbackSkill == null)
                return Back(id, "Cần chấm đủ ba tiêu chí tự luận.");
            app.LanguageUse = input.LanguageUse;
            app.LessonPlanning = input.LessonPlanning;
            app.FeedbackSkill = input.FeedbackSkill;
        }
        else
        {
            if (input.Decision != "rejected") return Back(id, "Ứng viên phải nộp bài kiểm tra mới nhất trước khi duyệt.");
            if (exam != null) exam.Status = "superseded";
        }
        app.Status = input.Decision;
        app.Feedback = input.Feedback.Trim();
        app.InternalNote = input.InternalNote?.Trim() ?? "";
        app.ReviewedBy = ReviewerId;
        app.ReviewedAt = DateTime.UtcNow;
        return await Save(app, "Đã lưu đánh giá và phản hồi cho ứng viên.");
    }
}
