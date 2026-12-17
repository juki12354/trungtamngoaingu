using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.ViewModels;

public class CourseInput
{
    [BindNever] public int Id { get; set; }
    [Required, MaxLength(180), Display(Name = "Tên khóa học")] public string Name { get; set; } = "";
    [Range(1, int.MaxValue), Display(Name = "Ngôn ngữ")] public int CategoryId { get; set; }
    [Range(1, int.MaxValue), Display(Name = "Giáo viên phụ trách")] public int TeacherId { get; set; }
    [Required, MaxLength(100), Display(Name = "Trình độ")] public string Level { get; set; } = "";
    [Range(1, 520), Display(Name = "Thời lượng (tuần)")] public int Duration { get; set; } = 12;
    [Range(1, 2000), Display(Name = "Số buổi")] public int Lessons { get; set; } = 24;
    [Range(0, 1000000000), Display(Name = "Học phí (đồng)")] public int Tuition { get; set; }
    [Required, MaxLength(2000), Display(Name = "Giới thiệu ngắn")] public string Description { get; set; } = "";
    [MaxLength(50000), Display(Name = "Nội dung chi tiết")] public string? Details { get; set; }
    [Required, MaxLength(300), Display(Name = "Ảnh bìa")] public string Image { get; set; } = "/images/adults.jpg";
    public List<string> Gallery { get; set; } = [];
    public bool IsActive { get; set; } = true;
    public bool IsFeatured { get; set; }

    public static CourseInput FromCourse(Course c) => new()
    {
        Id = c.Id, Name = c.Name, CategoryId = c.CategoryId, TeacherId = c.TeacherId,
        Level = c.Level, Duration = c.Duration, Lessons = c.Lessons, Tuition = c.Tuition,
        Description = c.Description, Details = c.Details, Image = c.Image,
        IsActive = c.IsActive, IsFeatured = c.IsFeatured,
        Gallery = c.Images.Select(i => i.Url).ToList()
    };
}
