using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Controllers;

// Local files are served by UseStaticFiles. This endpoint serves only re-encoded course images.
public class HostedImagesController(CenterContext db) : ControllerBase
{
    [HttpGet("/files/{id}.webp"), HttpHead("/files/{id}.webp")]
    public async Task<IActionResult> Image(string id, CancellationToken ct)
    {
        if (!db.Database.IsNpgsql() || !Guid.TryParseExact(id, "N", out _)) return NotFound();
        var url = $"/files/{id}.webp";
        var content = await db.HostedImages.Where(i => i.Url == url)
            .Select(i => i.Content).SingleOrDefaultAsync(ct);
        if (content == null) return NotFound();
        Response.Headers.CacheControl = "public, max-age=3600";
        Response.Headers.XContentTypeOptions = "nosniff";
        return File(content, "image/webp");
    }
}
