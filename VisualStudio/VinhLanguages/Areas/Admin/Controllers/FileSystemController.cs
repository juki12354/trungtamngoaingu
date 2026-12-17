using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using SkiaSharp;
using VinhLanguages.Models;

namespace VinhLanguages.Areas.Admin.Controllers;

// Only application-generated filenames are managed. Built-in assets stay read-only.
internal static class CourseFiles
{
    public const int MaxBytes = 5 * 1024 * 1024;

    private static List<string> LocalFiles(string root)
    {
        var files = Directory.CreateDirectory(Path.Combine(root, "files"));
        return files.EnumerateFiles("*.webp")
            .Where(f => !f.Attributes.HasFlag(FileAttributes.ReparsePoint) &&
                        Guid.TryParseExact(Path.GetFileNameWithoutExtension(f.Name), "N", out _))
            .OrderByDescending(f => f.CreationTimeUtc).Select(f => "/files/" + f.Name).ToList();
    }

    public static async Task<List<string>> AllAsync(CenterContext db, string root, bool includeBuiltIn = true)
    {
        var urls = db.Database.IsNpgsql()
            ? await db.HostedImages.OrderByDescending(i => i.Id).Select(i => i.Url).ToListAsync()
            : LocalFiles(root);
        var images = new DirectoryInfo(Path.Combine(root, "images"));
        if (includeBuiltIn && images.Exists)
            urls.AddRange(images.EnumerateFiles()
                .Where(f => f.Extension.ToLowerInvariant() is ".jpg" or ".jpeg" or ".png" or ".webp" or ".svg")
                .OrderBy(f => f.Name).Select(f => "/images/" + f.Name));
        return urls;
    }

    public static async Task<string> SaveAsync(CenterContext db, IFormFile? file, string root, CancellationToken ct)
    {
        if (file == null || file.Length is <= 0 or > MaxBytes ||
            Path.GetExtension(file.FileName).ToLowerInvariant() is not (".jpg" or ".jpeg" or ".png" or ".webp"))
            throw new InvalidDataException("Chọn ảnh JPG, PNG hoặc WebP, tối đa 5 MB.");
        await using var stream = new MemoryStream();
        await file.CopyToAsync(stream, ct);
        stream.Position = 0;
        using var codec = SKCodec.Create(stream);
        if (codec == null || codec.EncodedFormat is not (SKEncodedImageFormat.Jpeg or SKEncodedImageFormat.Png or SKEncodedImageFormat.Webp) ||
            (long)codec.Info.Width * codec.Info.Height > 16_000_000 || codec.Info.Width > 8192 || codec.Info.Height > 8192)
            throw new InvalidDataException("Ảnh phải là JPG, PNG hoặc WebP, tối đa 16 triệu điểm ảnh và 8.192 px mỗi cạnh.");

        // Decode before accepting a file and encode fresh bytes without EXIF or appended data.
        using var pixels = new SKBitmap(codec.Info.Width, codec.Info.Height);
        if (codec.GetPixels(pixels.Info, pixels.GetPixels()) != SKCodecResult.Success)
            throw new InvalidDataException("Không thể đọc toàn bộ ảnh. Hãy chọn ảnh khác.");
        using var image = SKImage.FromBitmap(pixels);
        using var encoded = image.Encode(SKEncodedImageFormat.Webp, 86);
        if (encoded == null) throw new InvalidDataException("Không thể chuyển ảnh sang WebP.");
        var name = Guid.NewGuid().ToString("N") + ".webp";
        if (db.Database.IsNpgsql())
        {
            var upload = new HostedImage { Url = "/files/" + name, Content = encoded.ToArray() };
            db.HostedImages.Add(upload);
            await db.SaveChangesAsync(ct);
            return upload.Url;
        }
        var folder = Directory.CreateDirectory(Path.Combine(root, "files"));
        var path = Path.Combine(folder.FullName, name);
        try { await System.IO.File.WriteAllBytesAsync(path, encoded.ToArray(), ct); }
        catch
        {
            System.IO.File.Delete(path);
            throw;
        }
        return "/files/" + name;
    }
}

[Area("Admin"), Authorize(Roles = "Admin"), AutoValidateAntiforgeryToken]
public class FileSystemController(CenterContext db, IWebHostEnvironment env) : Controller
{
    [HttpPost, RequestSizeLimit(CourseFiles.MaxBytes + 64 * 1024)]
    public async Task<IActionResult> Upload(IFormFile? file, CancellationToken ct)
    {
        bool useJson = Request.Headers.Accept.ToString().Contains("application/json");
        string message;
        try
        {
            var url = await CourseFiles.SaveAsync(db, file, env.WebRootPath, ct);
            if (useJson) return Json(new { url });
            TempData["EditorNotice"] = "Đã thêm ảnh vào thư viện.";
            return RedirectToAction("Index", "FileManager");
        }
        catch (InvalidDataException ex) { message = ex.Message; }
        catch (Exception ex) when (ex is NotSupportedException or ArgumentException)
        {
            message = "Tệp ảnh không hợp lệ hoặc bị hỏng. Vui lòng chọn ảnh khác.";
        }
        if (useJson) return BadRequest(new { message });
        TempData["EditorError"] = message;
        return RedirectToAction("Index", "FileManager");
    }

    [HttpPost]
    public async Task<IActionResult> Delete(string url)
    {
        bool hosted = db.Database.IsNpgsql();
        bool exists = hosted
            ? await db.HostedImages.AnyAsync(i => i.Url == url)
            : (await CourseFiles.AllAsync(db, env.WebRootPath, false)).Contains(url);
        if (!exists) return NotFound();
        if (await db.Courses.AnyAsync(c => c.Image == url || c.Details.Contains(url)) ||
            await db.CourseImages.AnyAsync(i => i.Url == url) ||
            await db.Teachers.AnyAsync(t => t.Image == url) ||
            await db.Blogs.AnyAsync(b => b.Image == url || b.Content.Contains(url)))
            TempData["EditorError"] = "Ảnh đang được sử dụng. Hãy thay ảnh trong nội dung liên quan trước.";
        else
        {
            if (hosted)
                await db.HostedImages.Where(i => i.Url == url).ExecuteDeleteAsync();
            else
                System.IO.File.Delete(Path.Combine(env.WebRootPath, "files", Path.GetFileName(url)));
            TempData["EditorNotice"] = "Đã xóa ảnh khỏi thư viện.";
        }
        return RedirectToAction("Index", "FileManager");
    }
}
