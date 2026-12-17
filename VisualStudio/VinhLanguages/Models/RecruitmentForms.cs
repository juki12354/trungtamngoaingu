using System.ComponentModel.DataAnnotations;

namespace VinhLanguages.Models;

public class CvInput
{
    [Required, StringLength(150, MinimumLength=2)] public string Name { get; set; } = "";
    [Required, StringLength(20), RegularExpression(@"^[+\d\s()-]{8,20}$")] public string Phone { get; set; } = "";
    public int CategoryId { get; set; }
    [Required] public string Level { get; set; } = "";
    [Required, StringLength(3000, MinimumLength=10)] public string Qualifications { get; set; } = "";
    [Required, Range(0,60)] public int? Experience { get; set; }
    [MaxLength(3000)] public string? CoverLetter { get; set; }
    [Required] public IFormFile? Cv { get; set; }
}

public class AssignInput
{
    [Required] public string Version { get; set; } = "";
    public bool CvVerified { get; set; }
    public int CategoryId { get; set; }
    [Required] public string Level { get; set; } = "";
    [Required, StringLength(2000, MinimumLength=15)] public string Basis { get; set; } = "";
    [MaxLength(1000)] public string? Reason { get; set; }
    [StringLength(2000, MinimumLength=30)] public string? LessonTask { get; set; }
    [StringLength(2000, MinimumLength=30)] public string? FeedbackTask { get; set; }
}

public class ReviewInput
{
    [Required] public string Version { get; set; } = "";
    public bool CvVerified { get; set; }
    public string Decision { get; set; } = "";
    [Range(0,20)] public int? LanguageUse { get; set; }
    [Range(0,30)] public int? LessonPlanning { get; set; }
    [Range(0,20)] public int? FeedbackSkill { get; set; }
    [Required, StringLength(3000, MinimumLength=10)] public string Feedback { get; set; } = "";
    [MaxLength(3000)] public string? InternalNote { get; set; }
}

public record RecruitmentPage(List<TeacherApplication> Applications, TeacherApplication? Current,
    TeacherAssessment? Exam, List<RecruitmentLanguage> Languages, CvInput Input);
public record RecruitmentSelect(List<RecruitmentLanguage> Languages, int CategoryId, string Level);
public record RecruitmentList(List<TeacherApplication> Rows, List<RecruitmentLanguage> Languages,
    int? CategoryId, string? Status, int Page, int Pages, int Total);
public record RecruitmentReview(TeacherApplication Candidate, List<TeacherAssessment> Exams,
    List<RecruitmentLanguage> Languages, bool CanReview);
