using System.Security.Cryptography;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage.ValueConversion;

namespace VinhLanguages.Models;

public partial class CenterContext
{
    // Match the SQL Server datetime2 contract. Event times already use UTC; birthdays
    // and class dates are civil dates. Never shift either using the server's time zone.
    private static void ConfigurePostgres(ModelBuilder b)
    {
        var timestamp = new ValueConverter<DateTime, DateTime>(
            value => DateTime.SpecifyKind(value, DateTimeKind.Unspecified), value => value);
        foreach (var property in b.Model.GetEntityTypes().SelectMany(e => e.GetProperties()))
        {
            if ((Nullable.GetUnderlyingType(property.ClrType) ?? property.ClrType) != typeof(DateTime)) continue;
            property.SetColumnType("timestamp without time zone");
            property.SetValueConverter(timestamp);
        }

        // PostgreSQL has no SQL Server rowversion. Keep the existing byte[] form
        // contracts and check the original token on every UPDATE and DELETE.
        b.Entity<TeacherApplication>().Property(a => a.Version).ValueGeneratedNever().IsConcurrencyToken();
        b.Entity<TeacherAssessment>().Property(a => a.Version).ValueGeneratedNever().IsConcurrencyToken();

        // SQL Server gets these checks from SQL/01, 05 and 06. The hosted schema is
        // created from EF and needs equivalent safeguards for the data it stores.
        b.Entity<Menu>().ToTable(t => t.HasCheckConstraint("ck_menu_parent", "\"Id\" <> \"ParentId\""));
        b.Entity<Account>().ToTable(t => t.HasCheckConstraint("ck_account_role", "\"Role\" IN ('Admin','Student')"));
        b.Entity<Course>().HasIndex(c => new { c.CategoryId, c.IsActive });
        b.Entity<Course>().ToTable(t => t.HasCheckConstraint("ck_course",
            "\"Duration\" > 0 AND \"Lessons\" > 0 AND \"Tuition\" >= 0"));
        b.Entity<SchoolClass>().HasIndex(c => new { c.CourseId, c.StartDate });
        b.Entity<SchoolClass>().ToTable(t => t.HasCheckConstraint("ck_class",
            "\"Capacity\" > 0 AND \"EndDate\" >= \"StartDate\""));
        b.Entity<Enrollment>().ToTable(t => t.HasCheckConstraint("ck_enrollment",
            "\"Tuition\" >= 0 AND \"Status\" IN ('Pending','Confirmed','Cancelled')"));
        b.Entity<Review>().ToTable(t => t.HasCheckConstraint("ck_review",
            "\"Stars\" BETWEEN 1 AND 5 AND num_nonnulls(\"CourseId\", \"BlogId\") = 1"));
        b.Entity<Question>().ToTable(t => t.HasCheckConstraint("ck_question",
            "\"Answer\" BETWEEN 0 AND 3 AND jsonb_typeof(\"Options\"::jsonb) = 'array'"));
        b.Entity<TestResult>().ToTable(t => t.HasCheckConstraint("ck_result", "\"Score\" BETWEEN 0 AND \"Total\""));
        b.Entity<Payment>().ToTable(t => t.HasCheckConstraint("ck_payment", """
            "Amount" > 0 AND "Status" IN ('Pending','Paid','Review','Cancelled')
            AND (("Status" = 'Paid' AND "PaidAt" IS NOT NULL AND
                  ("IsDemo" OR ("Reference" IS NOT NULL AND "PaymentLinkId" IS NOT NULL)))
                 OR ("Status" <> 'Paid' AND "PaidAt" IS NULL))
            """));
        b.Entity<TeacherApplication>().ToTable(t => t.HasCheckConstraint("ck_application", """
            "Experience" BETWEEN 0 AND 60 AND "Status" IN ('submitted','test_assigned','review','approved','rejected')
            AND "LanguageUse" BETWEEN 0 AND 20 AND "LessonPlanning" BETWEEN 0 AND 30 AND "FeedbackSkill" BETWEEN 0 AND 20
            AND "ReviewedBy" <> "AccountId"
            AND ("Status" <> 'approved' OR num_nonnulls("ReviewedBy","LanguageUse","LessonPlanning","FeedbackSkill") = 4)
            """));
        b.Entity<TeacherCv>().ToTable(t => t.HasCheckConstraint("ck_cv_size",
            $"octet_length(\"Content\") BETWEEN 1 AND {TeacherCv.MaxSize}"));
        b.Entity<TeacherAssessment>().HasIndex(e => new { e.ApplicationId, e.Id }).IsDescending(false, true);
        b.Entity<TeacherAssessment>().ToTable(t => t.HasCheckConstraint("ck_assessment", """
            "Status" IN ('assigned','started','submitted','superseded')
            AND "Total" > 0 AND "Score" BETWEEN 0 AND "Total"
            AND jsonb_typeof("Questions"::jsonb) = 'array' AND jsonb_typeof("Answers"::jsonb) = 'array'
            AND ("Status" <> 'submitted' OR num_nonnulls("StartedAt","SubmittedAt","Score") = 3)
            """));
    }

    private void RefreshVersions()
    {
        if (!Database.IsNpgsql()) return;
        foreach (var entry in ChangeTracker.Entries())
        {
            if (entry.State is not (EntityState.Added or EntityState.Modified)) continue;
            if (entry.Entity is TeacherApplication or TeacherAssessment)
                entry.Property(nameof(TeacherApplication.Version)).CurrentValue = RandomNumberGenerator.GetBytes(8);
        }
    }

    public override int SaveChanges(bool acceptAllChangesOnSuccess)
    {
        RefreshVersions();
        return base.SaveChanges(acceptAllChangesOnSuccess);
    }

    public override Task<int> SaveChangesAsync(bool acceptAllChangesOnSuccess, CancellationToken cancellationToken = default)
    {
        RefreshVersions();
        return base.SaveChangesAsync(acceptAllChangesOnSuccess, cancellationToken);
    }
}
