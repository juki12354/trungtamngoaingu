using Microsoft.EntityFrameworkCore;

namespace VinhLanguages.Models;

public partial class CenterContext(DbContextOptions<CenterContext> options) : DbContext(options)
{
    public DbSet<Menu> Menus => Set<Menu>();
    public DbSet<Account> Accounts => Set<Account>();
    public DbSet<Category> Categories => Set<Category>();
    public DbSet<Teacher> Teachers => Set<Teacher>();
    public DbSet<Course> Courses => Set<Course>();
    public DbSet<CourseImage> CourseImages => Set<CourseImage>();
    public DbSet<SchoolClass> Classes => Set<SchoolClass>();
    public DbSet<Enrollment> Enrollments => Set<Enrollment>();
    public DbSet<Blog> Blogs => Set<Blog>();
    public DbSet<Review> Reviews => Set<Review>();
    public DbSet<Contact> Contacts => Set<Contact>();
    public DbSet<Question> Questions => Set<Question>();
    public DbSet<TestResult> Results => Set<TestResult>();
    public DbSet<Payment> Payments => Set<Payment>();
    partial void ConfigureRecruitment(ModelBuilder b);

    protected override void OnModelCreating(ModelBuilder b)
    {
        var postgres = Database.IsNpgsql();
        if (postgres) b.HasDefaultSchema("vinh_mvc");
        var active = postgres ? "\"Status\" <> 'Cancelled'" : "[Status] <> N'Cancelled'";
        var linked = postgres ? "\"AccountId\" IS NOT NULL" : "[AccountId] IS NOT NULL";
        b.Entity<Menu>().ToTable("tb_Menu").HasOne(x => x.Parent).WithMany(x => x.Children).HasForeignKey(x => x.ParentId);
        b.Entity<Account>().ToTable("tb_Account").HasIndex(x => x.Email).IsUnique();
        b.Entity<Category>().ToTable("tb_Category").HasIndex(x => x.Code).IsUnique();
        b.Entity<Teacher>().ToTable("tb_Teacher");
        b.Entity<Course>().ToTable("tb_Course");
        b.Entity<CourseImage>().ToTable("tb_CourseImage").HasIndex(x => new { x.CourseId, x.Url }).IsUnique();
        b.Entity<SchoolClass>().ToTable("tb_Class").HasIndex(x => x.Name).IsUnique();
        b.Entity<Enrollment>().ToTable("tb_Enrollment").HasIndex(x => new { x.ClassId, x.Email })
            .IsUnique().HasFilter(active);
        b.Entity<Enrollment>().HasIndex(x => new { x.ClassId, x.AccountId })
            .IsUnique().HasFilter($"{active} AND {linked}");
        b.Entity<Blog>().ToTable("tb_Blog");
        b.Entity<Review>().ToTable("tb_Review");
        b.Entity<Contact>().ToTable("tb_Contact");
        b.Entity<Question>().ToTable("tb_Question");
        b.Entity<TestResult>().ToTable("tb_Result");
        b.Entity<Payment>().ToTable("tb_Payment").HasIndex(x => x.OrderCode).IsUnique();
        b.Entity<Payment>().HasIndex(x => new { x.EnrollmentId, x.IsDemo })
            .IsUnique().HasFilter(active);
        b.Entity<Payment>().HasIndex(x => x.PaymentLinkId).IsUnique();
        b.Entity<Payment>().HasIndex(x => x.Reference).IsUnique();
        ConfigureRecruitment(b);
        if (postgres) ConfigurePostgres(b);
        else
        {
            b.Ignore<HostedImage>();
            b.Ignore<Microsoft.AspNetCore.DataProtection.EntityFrameworkCore.DataProtectionKey>();
        }
        foreach (var link in b.Model.GetEntityTypes().SelectMany(x => x.GetForeignKeys()))
            link.DeleteBehavior = link.DeclaringEntityType.ClrType == typeof(CourseImage)
                ? DeleteBehavior.Cascade : DeleteBehavior.NoAction;
    }
}
public class Question
{
    public int Id { get; set; }
    public int CategoryId { get; set; }
    public Category? Category { get; set; }
    public string Level { get; set; } = "";
    public string Prompt { get; set; } = "";
    public string Options { get; set; } = "";
    public int Answer { get; set; }
}
public class TestResult
{
    public int Id { get; set; }
    public int AccountId { get; set; }
    public Account? Account { get; set; }
    public int CategoryId { get; set; }
    public Category? Category { get; set; }
    public int? CourseId { get; set; }
    public Course? Course { get; set; }
    public int Score { get; set; }
    public int Total { get; set; }
    public string Level { get; set; } = "";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
