using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage;
using VinhLanguages.Models;

namespace VinhLanguages.Data;

// The React application can use the same database in its own schema.
// Only a new or pre-provisioned empty MVC schema is eligible for bootstrapping.
public static class PostgresDatabase
{
    public static async Task Initialize(IServiceProvider services, IConfiguration config)
    {
        await using var scope = services.CreateAsyncScope();
        var db = scope.ServiceProvider.GetRequiredService<CenterContext>();
        if (db.Database.ProviderName != "Npgsql.EntityFrameworkCore.PostgreSQL" ||
            db.Model.GetEntityTypes().Any(t => t.GetSchema() != "vinh_mvc"))
            throw new InvalidOperationException("Cấu hình PostgreSQL phải dùng schema riêng vinh_mvc.");

        await using var transaction = await db.Database.BeginTransactionAsync();
        await using var cmd = db.Database.GetDbConnection().CreateCommand();
        cmd.Transaction = transaction.GetDbTransaction();

        // Transaction-scoped even behind a pooled Neon connection. Another instance
        // starting simultaneously sees either a complete installation or an empty DB.
        cmd.CommandText = "SELECT pg_catalog.pg_advisory_xact_lock(1736850629, 1)";
        await cmd.ExecuteNonQueryAsync();
        cmd.CommandText = """
            SELECT CASE
              WHEN pg_catalog.to_regclass('vinh_mvc.bootstrap') IS NOT NULL THEN 1
              WHEN EXISTS (SELECT FROM pg_catalog.pg_class
                           WHERE relnamespace = pg_catalog.to_regnamespace('vinh_mvc')) THEN -1
              ELSE 0 END
            """;
        var state = (int)(await cmd.ExecuteScalarAsync())!;
        if (state != 0)
        {
            cmd.CommandText = "SELECT version FROM vinh_mvc.bootstrap";
            if (state != 1 || await cmd.ExecuteScalarAsync() is not 1)
                throw new InvalidOperationException("Schema vinh_mvc đã tồn tại nhưng không có phiên bản phù hợp. Giữ nguyên dữ liệu.");
            await transaction.CommitAsync();
            return;
        }

        var email = config["ADMIN_EMAIL"]?.Trim().ToLowerInvariant();
        var password = config["ADMIN_PASSWORD"];
        if (string.IsNullOrWhiteSpace(email) || email.Length > 254 || !new EmailAddressAttribute().IsValid(email)
            || string.IsNullOrWhiteSpace(password) || password.Length is < 10 or > 128)
            throw new InvalidOperationException("Cần ADMIN_EMAIL hợp lệ và ADMIN_PASSWORD từ 10 đến 128 ký tự khi khởi tạo.");

        // EnsureCreated would skip the MVC tables if another app already has tables.
        // GenerateCreateScript uses the provider's mappings and explicit schema instead.
        cmd.CommandText = db.Database.GenerateCreateScript();
        await cmd.ExecuteNonQueryAsync();
        var admin = new Account { Email = email, FullName = "Ban đào tạo", Role = "Admin" };
        var hasher = scope.ServiceProvider.GetRequiredService<IPasswordHasher<Account>>();
        admin.PasswordHash = hasher.HashPassword(admin, password);
        db.Accounts.Add(admin);
        await db.SaveChangesAsync();
        if (admin.Id != 1) throw new InvalidOperationException("Mã tác giả dữ liệu mẫu không hợp lệ.");

        var root = scope.ServiceProvider.GetRequiredService<IHostEnvironment>().ContentRootPath;
        cmd.CommandText = await File.ReadAllTextAsync(Path.Combine(root, "SQL", "07-PostgresSample.sql"));
        await cmd.ExecuteNonQueryAsync();
        cmd.CommandText = """
            CREATE TABLE vinh_mvc.bootstrap (version integer PRIMARY KEY, initialized_at timestamptz NOT NULL);
            INSERT INTO vinh_mvc.bootstrap VALUES (1, CURRENT_TIMESTAMP);
            """;
        await cmd.ExecuteNonQueryAsync();
        await transaction.CommitAsync();
    }
}
