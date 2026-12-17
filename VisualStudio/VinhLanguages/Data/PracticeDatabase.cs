using Microsoft.AspNetCore.Identity;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
using System.Security.Cryptography;

namespace VinhLanguages.Data;

// Chỉ tạo dữ liệu mẫu cho database thực hành trên máy cục bộ.
public static class PracticeDatabase
{
    public static async Task Initialize(IServiceProvider services, string connection, string root)
    {
        var builder = new SqlConnectionStringBuilder(connection);
        var host = builder.DataSource.Split('\\')[0];
        if (builder.InitialCatalog != "VinhLanguages_Practice" || !builder.IntegratedSecurity ||
            !new[] { ".", "(local)", "(localdb)", "localhost", Environment.MachineName }.Contains(host, StringComparer.OrdinalIgnoreCase)) return;

        builder.InitialCatalog = "master";
        await using (var master = new SqlConnection(builder.ConnectionString))
        {
            await master.OpenAsync();
            await using var create = new SqlCommand(
                "IF DB_ID(N'VinhLanguages_Practice') IS NULL CREATE DATABASE [VinhLanguages_Practice]", master);
            await create.ExecuteNonQueryAsync();
        }
        using var scope = services.CreateScope();
        var db = scope.ServiceProvider.GetRequiredService<CenterContext>();
        await using var transaction = await db.Database.BeginTransactionAsync();
        await db.Database.ExecuteSqlRawAsync(
            "EXEC sp_getapplock @Resource=N'VinhSetup', @LockMode='Exclusive', @LockOwner='Transaction'");
        if (!await db.Database.SqlQueryRaw<int>(
            "SELECT 1 AS [Value] WHERE OBJECT_ID('dbo.tb_Course','U') IS NOT NULL").AnyAsync())
        {
            foreach (string file in new [] { "01-Schema.sql", "02-Sample.sql" })
            {
                var sql = await File.ReadAllTextAsync(Path.Combine(root, "SQL", file));
                await db.Database.ExecuteSqlRawAsync(sql);
            }
        }

        // These extensions must run on installations created before their introduction too.
        foreach (var file in new[] { "05-Payments.sql", "06-Recruitment.sql" })
            await db.Database.ExecuteSqlRawAsync(await File.ReadAllTextAsync(Path.Combine(root, "SQL", file)));

        var admin = await db.Accounts.SingleOrDefaultAsync(a => a.Email == "admin@vinh.local");
        if (admin is { IsActive: false, PasswordHash: "", Role: "Admin" })
        {
            var password = "VL!" + Convert.ToHexString(RandomNumberGenerator.GetBytes(10)) + "a";
            var hasher = scope.ServiceProvider.GetRequiredService<IPasswordHasher<Account>>();
            admin.PasswordHash = hasher.HashPassword(admin, password);
            admin.IsActive = true;
            await db.SaveChangesAsync();
            var folder = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "VinhLanguagesPractice");
            Directory.CreateDirectory(folder);
            await File.WriteAllLinesAsync(Path.Combine(folder, "Admin.txt"), new [] {
                "http://localhost:5286/dang-nhap", admin.Email, password
            });
        }
        await transaction.CommitAsync();
    }
}
