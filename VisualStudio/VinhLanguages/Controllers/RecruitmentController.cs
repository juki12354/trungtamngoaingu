using System.Security.Claims;
using System.Text.Json;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Controllers;

[Authorize, Route("ung-tuyen")]
[ResponseCache(NoStore = true, Location = ResponseCacheLocation.None)]
public class RecruitmentController(CenterContext db) : Controller
{
    private int AccountId => int.Parse(User.FindFirstValue(ClaimTypes.NameIdentifier)!);

    [HttpGet, AllowAnonymous]
    public async Task<IActionResult> Index(int? id, bool newCv = false)
    {
        if (User.Identity?.IsAuthenticated != true)
            return View(new RecruitmentPage([], null, null, [], new CvInput()));
        return await Portal(id, newCv, new CvInput { Name = User.Identity.Name ?? "",
            Phone = User.FindFirstValue(ClaimTypes.MobilePhone) ?? "" });
    }

    private async Task<IActionResult> Portal(int? id, bool newCv, CvInput input)
    {
        var rows = await db.TeacherApplications.AsNoTracking().Where(a => a.AccountId == AccountId)
            .Include(a => a.Category).OrderByDescending(a => a.Id).ToListAsync();
        var current = newCv ? null : rows.FirstOrDefault(a => id == null || a.Id == id);
        if (!newCv && id != null && current == null) return NotFound();
        var exam = current == null ? null : await db.TeacherAssessments.AsNoTracking().Include(e => e.Category)
            .Where(e => e.ApplicationId == current.Id).OrderByDescending(e => e.Id).FirstOrDefaultAsync();
        var languages = current == null ? await RecruitmentLanguage.Load(db) : [];
        return View("Index", new RecruitmentPage(rows, current, exam, languages, input));
    }

    [HttpPost, RequestSizeLimit(6 * 1024 * 1024)]
    public async Task<IActionResult> Apply([FromForm] CvInput input)
    {
        Task<IActionResult> Invalid(string message)
        {
            ViewData["CvError"] = message;
            return Portal(null, true, input);
        }
        if (!ModelState.IsValid || input.Name.Trim().Length < 2 || input.Qualifications.Trim().Length < 10 ||
            input.Phone.Count(char.IsAsciiDigit) < 8)
            return await Invalid("Kiểm tra họ tên, số điện thoại, số năm kinh nghiệm, bằng cấp và tệp đính kèm.");
        if (input.Cv == null || input.Cv.Length is 0 or > TeacherCv.MaxSize)
            return await Invalid("Vui lòng chọn một tệp CV dung lượng tối đa 5 MB.");
        var languages = await RecruitmentLanguage.Load(db);
        if (!languages.Any(l => l.Id == input.CategoryId && l.Levels.Contains(input.Level)))
            return await Invalid("Cấp độ chưa khớp với ngôn ngữ ứng tuyển.");
        const string duplicate = "Bạn đã có hồ sơ đang xử lý hoặc đã được duyệt cho ngôn ngữ này.";
        if (await db.TeacherApplications.AnyAsync(a => a.AccountId == AccountId &&
            a.CategoryId == input.CategoryId && a.Status != "rejected")) return await Invalid(duplicate);

        using var buffer = new MemoryStream((int)input.Cv.Length);
        await input.Cv.CopyToAsync(buffer, HttpContext.RequestAborted);
        var bytes = buffer.ToArray();
        if (!TeacherCv.Valid(input.Cv.FileName, bytes))
            return await Invalid("Chỉ nhận tệp PDF hoặc DOCX hợp lệ. Kiểm tra tên tệp và nội dung CV.");
        var application = new TeacherApplication
        {
            AccountId = AccountId, Email = User.FindFirstValue(ClaimTypes.Email)!,
            Name = input.Name.Trim(), Phone = input.Phone.Trim(), CategoryId = input.CategoryId,
            Level = input.Level, Qualifications = input.Qualifications.Trim(), Experience = input.Experience!.Value,
            CoverLetter = input.CoverLetter?.Trim() ?? "", FileName = input.Cv.FileName,
            Cv = new TeacherCv { Content = bytes }
        };
        db.TeacherApplications.Add(application);
        try { await db.SaveChangesAsync(); }
        catch (DbUpdateException e) when (DatabaseConflict.Duplicate(e))
        {
            return await Invalid(duplicate);
        }
        return RedirectToAction(nameof(Index), new { application.Id });
    }

    [HttpGet("{id:int}/cv")]
    public async Task<IActionResult> Download(int id)
    {
        bool admin = User.IsInRole("Admin");
        var file = await db.TeacherCvs.AsNoTracking()
            .Where(c => c.ApplicationId == id && (admin || c.Application!.AccountId == AccountId))
            .Select(c => new { c.Content, c.Application!.FileName }).SingleOrDefaultAsync();
        if (file == null) return NotFound();
        Response.Headers.XContentTypeOptions = "nosniff";
        return File(file.Content, file.FileName.EndsWith(".pdf", StringComparison.OrdinalIgnoreCase)
            ? "application/pdf" : "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
            file.FileName);
    }

    [HttpPost("{id:int}/bat-dau")]
    public async Task<IActionResult> Start(int id, int assessmentId)
    {
        var app = await db.TeacherApplications.SingleOrDefaultAsync(a => a.Id == id && a.AccountId == AccountId);
        if (app == null) return NotFound();
        var exam = await Latest(id);
        if (app.Status == "test_assigned" && exam?.Id == assessmentId && exam.Status == "assigned")
        {
            exam.Status = "started";
            exam.StartedAt = DateTime.UtcNow;
            try { await db.SaveChangesAsync(); }
            catch (DbUpdateConcurrencyException) { TempData["ExamError"] = "Đề đã thay đổi. Kiểm tra trạng thái mới nhất."; }
        }
        return RedirectToAction(nameof(Index), new { id });
    }

    private Task<TeacherAssessment?> Latest(int id) => db.TeacherAssessments.Where(e => e.ApplicationId == id)
        .OrderByDescending(e => e.Id).FirstOrDefaultAsync();

    [HttpPost("{id:int}/luu-nhap")]
    public Task<IActionResult> Draft(int id, [FromForm] int assessmentId) => Save(id, assessmentId, false);

    [HttpPost("{id:int}/nop-bai")]
    public Task<IActionResult> Submit(int id, [FromForm] int assessmentId) => Save(id, assessmentId, true);

    private async Task<IActionResult> Save(int id, int assessmentId, bool submit)
    {
        IActionResult Invalid(string message)
        {
            if (!submit) return Conflict(new { error = message });
            TempData["ExamError"] = message;
            return RedirectToAction(nameof(Index), new { id });
        }
        var app = await db.TeacherApplications.SingleOrDefaultAsync(a => a.Id == id && a.AccountId == AccountId);
        if (app == null) return NotFound();
        var exam = await Latest(id);
        if (app.Status != "test_assigned" || exam == null || exam.Id != assessmentId || !exam.Open)
            return Invalid("Đề đã đóng, hết giờ hoặc đã được thay thế. Vui lòng kiểm tra lại hồ sơ.");
        var form = await Request.ReadFormAsync();
        var items = exam.Items();
        var answers = new int?[items.Length];
        for (int i = 0; i < items.Length; i++)
        {
            var value = form["q" + i];
            if (value.Count == 0) continue;
            if (value.Count != 1 || !int.TryParse(value[0], out int index) || index < 0 || index >= items[i].Options.Length)
                return Invalid("Lựa chọn trắc nghiệm không hợp lệ.");
            answers[i] = index;
        }
        var lesson = form["Lesson"].ToString();
        var correction = form["Correction"].ToString();
        if (lesson.Length > 6000 || correction.Length > 6000)
            return Invalid("Mỗi bài tự luận tối đa 6.000 ký tự.");
        exam.Answers = JsonSerializer.Serialize(answers);
        exam.Lesson = lesson;
        exam.Correction = correction;
        bool complete = answers.All(i => i.HasValue) && lesson.Trim().Length >= 80 && correction.Trim().Length >= 80;
        if (submit && complete)
        {
            exam.Score = items.Where((q, i) => q.Answer == answers[i]).Count();
            exam.Status = "submitted";
            exam.SubmittedAt = DateTime.UtcNow;
            app.Status = "review";
            app.UpdatedAt = DateTime.UtcNow;
        }
        try { await db.SaveChangesAsync(); }
        catch (DbUpdateConcurrencyException) { return Invalid("Bài làm vừa thay đổi. Mở lại hồ sơ để kiểm tra."); }
        if (!submit) return Json(new { saved = true });
        if (!complete) return Invalid("Đã lưu nháp. Trả lời đủ trắc nghiệm và viết ít nhất 80 ký tự cho mỗi bài tự luận.");
        return RedirectToAction(nameof(Index), new { id });
    }
}
