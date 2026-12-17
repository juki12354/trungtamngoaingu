using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace VinhLanguages.Models;

public class Menu
{
    public int Id { get; set; }
    [Required, MaxLength(100)] public string Title { get; set; } = "";
    [Required, MaxLength(300)] public string Url { get; set; } = "";
    public int? ParentId { get; set; }
    public Menu? Parent { get; set; }
    public List<Menu> Children { get; set; } = [];
    public int SortOrder { get; set; }
    public bool IsActive { get; set; } = true;
}

public class Category
{
    public int Id { get; set; }
    [Required, MaxLength(100)] public string Name { get; set; } = "";
    [Required, MaxLength(8)] public string Code { get; set; } = "";
    public List<Course> Courses { get; set; } = [];
}

public class Teacher
{
    public int Id { get; set; }
    [MaxLength(150)] public string Name { get; set; } = "";
    [MaxLength(300)] public string Image { get; set; } = "";
    public string Bio { get; set; } = "";
    public string Degree { get; set; } = "";
    public string Achievements { get; set; } = "";
    public int Experience { get; set; }
}

public class Course
{
    public int Id { get; set; }
    [Required, MaxLength(180)] public string Name { get; set; } = "";
    public int CategoryId { get; set; }
    public Category? Category { get; set; }
    public int TeacherId { get; set; }
    public Teacher? Teacher { get; set; }
    [Required, MaxLength(100)] public string Level { get; set; } = "";
    [Range(1,520)] public int Duration { get; set; }
    [Range(1,2000)] public int Lessons { get; set; }
    [Range(0,1000000000)] public int Tuition { get; set; }
    [MaxLength(300)] public string Image { get; set; } = "";
    [Required, MaxLength(2000)] public string Description { get; set; } = "";
    public string Details { get; set; } = "";
    public bool IsActive { get; set; } = true;
    public bool IsFeatured { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public List<CourseImage> Images { get; set; } = [];
    public List<SchoolClass> Classes { get; set; } = [];
    public List<Review> Reviews { get; set; } = [];
}

public class CourseImage
{
    public int Id { get; set; }
    public int CourseId { get; set; }
    public Course? Course { get; set; }
    [Required, MaxLength(300)] public string Url { get; set; } = "";
}

public class SchoolClass
{
    public int Id { get; set; }
    [Required, MaxLength(90)] public string Name { get; set; } = "";
    public int CourseId { get; set; }
    public Course? Course { get; set; }
    public int TeacherId { get; set; }
    public Teacher? Teacher { get; set; }
    public DateTime StartDate { get; set; }
    public DateTime EndDate { get; set; }
    [MaxLength(200)] public string Schedule { get; set; } = "";
    [MaxLength(120)] public string Campus { get; set; } = "";
    [MaxLength(60)] public string Room { get; set; } = "";
    public int Capacity { get; set; }
    public bool IsActive { get; set; } = true;
    public List<Enrollment> Enrollments { get; set; } = [];
}

public class Account
{
    public int Id { get; set; }
    [Required, MaxLength(120)] public string FullName { get; set; } = "";
    [Required, EmailAddress, MaxLength(254)] public string Email { get; set; } = "";
    [MaxLength(20)] public string Phone { get; set; } = "";
    [MaxLength(400)] public string PasswordHash { get; set; } = "";
    [MaxLength(24)] public string Role { get; set; } = "Student";
    public bool IsActive { get; set; } = true;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}

public class Enrollment
{
    public List<Payment> Payments { get; set; } = [];
    public int Id { get; set; }
    public int? AccountId { get; set; }
    public Account? Account { get; set; }
    public int ClassId { get; set; }
    public SchoolClass? Class { get; set; }
    [Required, MaxLength(120)] public string FullName { get; set; } = "";
    [Required, EmailAddress, MaxLength(254)] public string Email { get; set; } = "";
    [Required, MaxLength(20)] public string Phone { get; set; } = "";
    public DateTime? Birthday { get; set; }
    [MaxLength(2000)] public string Note { get; set; } = "";
    public int Tuition { get; set; }
    [MaxLength(20)] public string Status { get; set; } = "Pending";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}

public class Contact
{
    public int Id { get; set; }
    [Required, MaxLength(120)] public string FullName { get; set; } = "";
    [Required, EmailAddress, MaxLength(254)] public string Email { get; set; } = "";
    [Required, MaxLength(20)] public string Phone { get; set; } = "";
    [MaxLength(200)] public string Subject { get; set; } = "";
    [Required, MaxLength(3000)] public string Message { get; set; } = "";
    public bool IsRead { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}

public class Blog
{
    public int Id { get; set; }
    [Required, MaxLength(210)] public string Title { get; set; } = "";
    public string Image { get; set; } = "";
    public string Summary { get; set; } = "";
    public string Content { get; set; } = "";
    public string Category { get; set; } = "";
    public int AuthorId { get; set; }
    public Account? Author { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public bool IsActive { get; set; } = true;
    public List<Review> Reviews { get; set; } = [];
}

public class Review
{
    public int Id { get; set; }
    public int? AccountId { get; set; }
    public Account? Account { get; set; }
    public int? CourseId { get; set; }
    public Course? Course { get; set; }
    public int? BlogId { get; set; }
    public Blog? Blog { get; set; }
    [MaxLength(120)] public string FullName { get; set; } = "";
    [MaxLength(2000)] public string Content { get; set; } = "";
    public int Stars { get; set; } = 5;
    public bool IsActive { get; set; } = true;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
