using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using System.IO.Compression;
using System.Security.Cryptography;
using System.Text.Json;
using Microsoft.EntityFrameworkCore;

namespace VinhLanguages.Models;

public partial class CenterContext
{
    public DbSet<TeacherApplication> TeacherApplications => Set<TeacherApplication>();
    public DbSet<TeacherCv> TeacherCvs => Set<TeacherCv>();
    public DbSet<TeacherAssessment> TeacherAssessments => Set<TeacherAssessment>();

    partial void ConfigureRecruitment(ModelBuilder b)
    {
        var applications = b.Entity<TeacherApplication>().ToTable("tb_TeacherApplication");
        applications.HasOne<Account>().WithMany().HasForeignKey(x => x.AccountId);
        applications.HasOne<Account>().WithMany().HasForeignKey(x => x.ReviewedBy);
        applications.HasIndex(x => new { x.AccountId, x.CategoryId }).IsUnique()
            .HasFilter(Database.IsNpgsql() ? "\"Status\" <> 'rejected'" : "[Status] <> N'rejected'");
        b.Entity<TeacherCv>().ToTable("tb_TeacherCv").HasOne(x => x.Application)
            .WithOne(x => x.Cv).HasForeignKey<TeacherCv>(x => x.ApplicationId);
        var exams = b.Entity<TeacherAssessment>().ToTable("tb_TeacherAssessment");
        exams.HasOne<Account>().WithMany().HasForeignKey(x => x.CreatedBy);
        exams.HasOne<TeacherApplication>().WithMany().HasForeignKey(x => x.ApplicationId);
    }
}

public class TeacherApplication
{
    public int Id { get; set; }
    public int AccountId { get; set; }
    public int CategoryId { get; set; }
    public Category? Category { get; set; }
    [MaxLength(40)] public string Level { get; set; } = "";
    [MaxLength(150)] public string Name { get; set; } = "";
    [MaxLength(254)] public string Email { get; set; } = "";
    [MaxLength(20)] public string Phone { get; set; } = "";
    [MaxLength(3000)] public string Qualifications { get; set; } = "";
    public int Experience { get; set; }
    [MaxLength(3000)] public string CoverLetter { get; set; } = "";
    [MaxLength(180)] public string FileName { get; set; } = "";
    public TeacherCv? Cv { get; set; }
    [MaxLength(20)] public string Status { get; set; } = "submitted";
    [MaxLength(3000)] public string Feedback { get; set; } = "";
    [MaxLength(3000)] public string InternalNote { get; set; } = "";
    public int? LanguageUse { get; set; }
    public int? LessonPlanning { get; set; }
    public int? FeedbackSkill { get; set; }
    public int? ReviewedBy { get; set; }
    public DateTime? ReviewedAt { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime UpdatedAt { get; set; } = DateTime.UtcNow;
    [Timestamp] public byte[] Version { get; set; } = [];

    public bool Closed => Status is "approved" or "rejected";
    public static IReadOnlyDictionary<string,string> Labels { get; } = new Dictionary<string,string>
    {
        ["submitted"] = "Chờ đối chiếu CV",
        ["test_assigned"] = "Đã giao bài kiểm tra",
        ["review"] = "Chờ đánh giá",
        ["approved"] = "Đã duyệt",
        ["rejected"] = "Không duyệt"
    };
}

// CV không nằm trong wwwroot. Truy vấn danh sách và chi tiết không tải nội dung tệp.
public class TeacherCv
{
    [Key, DatabaseGenerated(DatabaseGeneratedOption.None)] public int ApplicationId { get; set; }
    public TeacherApplication? Application { get; set; }
    public byte[] Content { get; set; } = [];
    public const int MaxSize = 5 * 1024 * 1024;

    public static bool Valid(string name, byte[] content)
    {
        if (name.Length is < 1 or > 180 || name.IndexOfAny(Path.GetInvalidFileNameChars()) >= 0 ||
            name.Contains('\\') || name.Any(char.IsControl) || content.Length is 0 or > MaxSize) return false;
        if (name.EndsWith(".pdf", StringComparison.OrdinalIgnoreCase))
            return content.AsSpan().StartsWith("%PDF-"u8)
                && content.AsSpan(Math.Max(0, content.Length - 1024)).IndexOf("%%EOF"u8) >= 0;
        if (!name.EndsWith(".docx", StringComparison.OrdinalIgnoreCase)) return false;
        try
        {
            using var archive = new ZipArchive(new MemoryStream(content), ZipArchiveMode.Read);
            if (archive.Entries.Count > 2000) return false;
            long remaining = 30 * 1024 * 1024;
            foreach (var entry in archive.Entries)
            {
                string path = entry.FullName;
                if (entry.IsEncrypted || (remaining -= entry.Length) < 0 ||
                    path.Contains("vbaProject", StringComparison.OrdinalIgnoreCase) ||
                    path.EndsWith(".exe", StringComparison.OrdinalIgnoreCase) ||
                    path.EndsWith(".bin", StringComparison.OrdinalIgnoreCase)) return false;
            }
            return archive.GetEntry("[Content_Types].xml")?.Length > 0
                && archive.GetEntry("word/document.xml")?.Length > 0;
        }
        catch (InvalidDataException) { return false; }
    }
}

public class TeacherAssessment
{
    public int Id { get; set; }
    public int ApplicationId { get; set; }
    public int CategoryId { get; set; }
    public Category? Category { get; set; }
    [MaxLength(40)] public string Level { get; set; } = "";
    [MaxLength(2000)] public string Basis { get; set; } = "";
    [MaxLength(1000)] public string Reason { get; set; } = "";
    [MaxLength(20)] public string Status { get; set; } = "assigned";
    public int CreatedBy { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime? StartedAt { get; set; }
    public DateTime? SubmittedAt { get; set; }
    public string Questions { get; set; } = "";
    [MaxLength(2000)] public string LessonTask { get; set; } = "";
    [MaxLength(2000)] public string FeedbackTask { get; set; } = "";
    public string Answers { get; set; } = "[]";
    public string Lesson { get; set; } = "";
    public string Correction { get; set; } = "";
    public int? Score { get; set; }
    public int Total { get; set; }
    [Timestamp] public byte[] Version { get; set; } = [];

    public DateTime? Expires => StartedAt?.AddHours(1);
    public bool Open => Status == "started" && Expires > DateTime.UtcNow;
    public int? AutoPoints => Score == null ? null :
        (int)Math.Round(30d * Score.Value / Total, MidpointRounding.AwayFromZero);
    public string Label => Status switch
    {
        "assigned" => "Chưa bắt đầu",
        "started" => Open ? "Đang làm bài" : "Đã hết giờ",
        "submitted" => "Đã nộp",
        _ => "Đề đã đóng"
    };
    public ExamItem[] Items() => JsonSerializer.Deserialize<ExamItem[]>(Questions)!;
    public int?[] Choices() => JsonSerializer.Deserialize<int?[]>(Answers)!;
}

public record ExamItem(string Level, string Skill, string Prompt, string[] Options, int Answer)
{
    // Lưu một bản đề độc lập để lần mở lại và chấm điểm dùng đúng thứ tự ban đầu.
    public static ExamItem From(Question source, int ordinal)
    {
        var choices = JsonSerializer.Deserialize<string[]>(source.Options)!;
        int[] order = [0, 1, 2, 3];
        RandomNumberGenerator.Shuffle<int>(order);
        // Cùng thứ tự kỹ năng với bộ đề tb_Question trong 02-Sample.sql.
        var skill = ordinal switch { 0 => "Từ vựng", 1 => "Ngữ pháp", 2 => "Đọc hiểu", _ => "Kiến thức ngôn ngữ" };
        return new(source.Level, skill, source.Prompt, order.Select(i => choices[i]).ToArray(),
            Array.IndexOf(order, source.Answer));
    }
}

public record RecruitmentLanguage(int Id, string Name, string[] Levels)
{
    public static async Task<List<RecruitmentLanguage>> Load(CenterContext db)
    {
        var rows = await db.Questions.AsNoTracking().OrderBy(q => q.Id)
            .Select(q => new {q.CategoryId, q.Category!.Name, q.Level}).ToListAsync();
        return rows.GroupBy(q => new {q.CategoryId, q.Name})
            .Select(g => new RecruitmentLanguage(g.Key.CategoryId, g.Key.Name, g.Select(q => q.Level).Distinct().ToArray()))
            .ToList();
    }
}
