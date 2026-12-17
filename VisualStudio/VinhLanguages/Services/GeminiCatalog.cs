using System.Globalization;
using System.Text;
using System.Text.RegularExpressions;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Caching.Memory;
using VinhLanguages.Models;

namespace VinhLanguages.Services;

// Only the following public fields may be included in Gemini's context.
internal sealed record ChatCourse(int Id, string Language, string Name, string Level,
    int TuitionVnd, int Weeks, int Lessons, string Teacher, string Degree, int ExperienceYears);
internal sealed record ChatClass(int Id, int CourseId, string Name, DateTime StartDate,
    string Schedule, string Campus, string Teacher, int Seats);
internal sealed record GeminiCatalog(string[] Languages, ChatCourse[] Courses, ChatClass[] Classes)
{
    private static string Fold(string value) => Regex.Replace(
        value.ToLowerInvariant().Replace('đ', 'd').Normalize(NormalizationForm.FormD), @"\p{M}", "");

    public static async Task<GeminiCatalog> ForQuestionAsync(CenterContext db, IMemoryCache cache,
        string message, List<ChatTurn> history, CancellationToken cancel)
    {
        var courses = await cache.GetOrCreateAsync("chat:courses", entry =>
        {
            entry.AbsoluteExpirationRelativeToNow = TimeSpan.FromSeconds(30);
            return db.Courses.AsNoTracking().Where(c => c.IsActive).OrderBy(c => c.Id)
                .Select(c => new ChatCourse(c.Id, c.Category!.Name, c.Name, c.Level, c.Tuition,
                    c.Duration, c.Lessons, c.Teacher!.Name, c.Teacher.Degree.Substring(0, 150),
                    c.Teacher.Experience)).ToArrayAsync(cancel);
        }) ?? [];
        var languages = courses.Select(c => c.Language).Distinct().ToArray();

        // A follow-up like “có lớp cuối tuần không?” inherits the previous language.
        var questions = history.Where(t => t.Role == "user").Select(t => t.Text).Append(message)
            .Reverse().Select(Fold).ToArray();
        string[] selected = [];
        foreach (var q in questions)
        {
            selected = languages.Where(language => q.Contains(Fold(language)) || Fold(language) switch
            {
                "tieng trung" => q.Contains("hsk") || q.Contains("chinese"),
                "tieng han" => q.Contains("topik") || q.Contains("korean"),
                "tieng nhat" => Regex.IsMatch(q, @"\b(jlpt|n[1-5]|japanese)\b"),
                "tieng anh" => Regex.IsMatch(q, @"\b(ielts|toeic|english)\b"),
                _ => false
            }).ToArray();
            if (selected.Length != 0) break;
        }
        var query = string.Join(' ', questions.Take(2));
        var terms = Regex.Matches(query, @"[\p{L}\d]+").Select(m => m.Value).ToHashSet();
        int Score(ChatCourse c)
        {
            var words = Fold($"{c.Name} {c.Level} {c.Teacher}").Split(' ');
            var score = words.Count(terms.Contains);
            if (query.Contains(Fold(c.Level))) score += 5;
            if (Regex.IsMatch(query, "moi hoc|bat dau|mat goc|nhap mon")
                && Regex.IsMatch(Fold(c.Name), "can ban|nhap mon")) score += 5;
            return score;
        }
        var ranked = courses.Where(c => selected.Length == 0 || selected.Contains(c.Language))
            .OrderByDescending(Score).Take(40).ToArray();
        var ids = ranked.Select(c => c.Id).ToArray();

        // Seats change with each confirmation. Read current counts, never student records.
        var today = DateTime.UtcNow.AddHours(7).Date;
        var slots = await db.Classes.AsNoTracking()
            .Where(c => ids.Contains(c.CourseId) && c.IsActive && c.Course!.IsActive && c.StartDate >= today)
            .Where(c => db.OccupiedSeats.Count(e => e.ClassId == c.Id) < c.Capacity)
            .Select(c => new ChatClass(c.Id, c.CourseId, c.Name, c.StartDate, c.Schedule, c.Campus,
                c.Teacher!.Name, c.Capacity - db.OccupiedSeats.Count(e => e.ClassId == c.Id)))
            .ToArrayAsync(cancel);
        bool Preferred(ChatClass slot)
        {
            if (query.Contains("cuoi tuan")) return Regex.IsMatch(Fold(slot.Schedule), "thu 7|chu nhat");
            if (Regex.IsMatch(query, @"\b(buoi|ca|lop|hoc) toi\b")) return Regex.IsMatch(slot.Schedule, @"\b(1[789]|2[01]):");
            if (terms.Contains("sang")) return Regex.IsMatch(slot.Schedule, @"\b(0?[6789]|1[01]):");
            return false;
        }
        var classes = slots.OrderByDescending(Preferred).ThenBy(c => Array.IndexOf(ids, c.CourseId))
            .ThenBy(c => c.StartDate).ThenBy(c => c.Id).Take(32).ToArray();
        return new(languages, ranked, classes);
    }

    public ChatAnswer Advice(string message, string? aiReply)
    {
        var q = Fold(message);
        ChatAnswer Suggest(string text, params ChatLink[] links)
            => new(aiReply ?? text, aiReply == null ? "catalog" : "gemini", links);
        if (Regex.IsMatch(q, "ung tuyen|tuyen dung|nop cv|xin viec"))
            return Suggest("Vào mục Tuyển dụng để gửi CV và làm bài đánh giá theo ngôn ngữ, trình độ đã chọn.",
                new ChatLink("Ứng tuyển giáo viên", "/ung-tuyen"));
        if (Regex.IsMatch(q, "thanh toan|dong hoc phi|chuyen khoan|payos|ma qr"))
            return Suggest("Mở trang thanh toán sau khi đăng ký lớp hoặc xem học phí trong Cổng học viên. Nếu bạn đã chuyển tiền, hãy kiểm tra trạng thái và liên hệ trung tâm trước khi chuyển thêm.",
                new ChatLink("Cổng học viên", "/hoc-vien"), new ChatLink("Liên hệ", "/lien-he"));
        if (Regex.IsMatch(q, "kiem tra|xep lop|danh gia|bai test"))
            return Suggest("Mở Kiểm tra trình độ, chọn ngôn ngữ và trả lời đủ câu hỏi để xem mức tham khảo cùng gợi ý khóa học.",
                new ChatLink("Làm bài kiểm tra", "/kiem-tra"));
        if (Regex.IsMatch(q, "lien he|dia chi|co so|hotline|dien thoai"))
            return Suggest("Bạn có thể gửi yêu cầu tư vấn hoặc xem thông tin các cơ sở tại trang Liên hệ.",
                new ChatLink("Liên hệ trung tâm", "/lien-he"));
        if (q.Contains("dang ky") && !q.Contains("tieng"))
            return Suggest("Chọn lớp trong Lịch khai giảng, nhấn Đăng ký, kiểm tra lại lớp và điền thông tin. Bạn có thể theo dõi đơn trong Cổng học viên sau khi đăng nhập.",
                new ChatLink("Đăng ký lớp", "/dang-ky"));
        if (Courses.Length == 0 || Regex.IsMatch(q, "ngon ngu nao|nhung tieng|bao nhieu tieng|ngoai ngu nao"))
            return Suggest(Courses.Length == 0 ? "Bạn hãy liên hệ trung tâm để được tư vấn về các lớp sắp mở."
                : "Các ngôn ngữ đang có khóa học gồm " + string.Join(", ", Languages) + ". Bạn muốn học tiếng nào?",
                new ChatLink("Khám phá khóa học", "/khoa-hoc"));

        var lines = new List<string>();
        var links = new List<ChatLink>();
        foreach (var course in Courses.Take(2))
        {
            var tuition = course.TuitionVnd.ToString("N0", CultureInfo.GetCultureInfo("vi-VN"));
            var slot = Classes.FirstOrDefault(s => s.CourseId == course.Id);
            lines.Add($"{course.Name} ({course.Level}) · {tuition} đ · {course.Weeks} tuần, {course.Lessons} buổi."
                + (slot == null ? $"\nGiáo viên phụ trách khóa học: {course.Teacher}."
                    : $"\n{slot.Name} · {slot.Teacher} · {slot.Campus}\nKhai giảng {slot.StartDate:dd/MM/yyyy} · {slot.Schedule} · còn {slot.Seats} chỗ."));
            links.Add(new(course.Name, $"/khoa-hoc/{course.Id}"));
        }
        return Suggest("Bạn có thể tham khảo các khóa sau.\n\n" + string.Join("\n\n", lines), links.ToArray());
    }
}
