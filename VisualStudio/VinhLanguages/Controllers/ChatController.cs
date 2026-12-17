using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Caching.Memory;
using VinhLanguages.Services;

namespace VinhLanguages.Controllers;

public sealed record ChatRequest(string Message, List<ChatTurn>? History);

[ResponseCache(NoStore = true, Location = ResponseCacheLocation.None)]
public sealed class ChatController(GeminiChat chat, IMemoryCache cache) : Controller
{
    [HttpGet("/api/chat/status")]
    public IActionResult Status() => Json(new { enabled = chat.Enabled });

    [HttpPost("/api/chat"), ValidateAntiForgeryToken, RequestSizeLimit(160_000)]
    public async Task<IActionResult> Answer([FromBody] ChatRequest? request, CancellationToken cancel)
    {
        if (!ModelState.IsValid || request == null || string.IsNullOrWhiteSpace(request.Message)
            || request.Message.Length > 2000)
            return BadRequest(new { error = "Hãy nhập câu hỏi từ 1 đến 2.000 ký tự." });

        var history = request.History ?? [];
        if (history.Count > 12 || history.Count % 2 != 0 ||
            history.Where((turn, index) => turn == null || turn.Role != (index % 2 == 0 ? "user" : "model")
                || string.IsNullOrWhiteSpace(turn.Text) || turn.Text.Length > 6000).Any()
            || history.Sum(t => t.Text.Length) > 24000)
            return BadRequest(new { error = "Lịch sử không hợp lệ. Hãy bắt đầu cuộc trò chuyện mới." });

        if (!AllowQuestion())
        {
            Response.Headers.RetryAfter = "60";
            return StatusCode(429, new { error = "Có nhiều câu hỏi cùng lúc. Vui lòng thử lại sau một phút." });
        }

        var message = request.Message.Trim();
        if (GeminiChat.ContainsSensitiveData(message) || history.Any(t => GeminiChat.ContainsSensitiveData(t.Text)))
            return BadRequest(new { error = "Hãy bỏ thông tin cá nhân, mã xác thực và khóa bí mật trước khi gửi." });

        return Json(await chat.AnswerAsync(message, history, cancel));
    }

    // One fixed window per application instance. Store only counters, never chat text.
    private static readonly Lock Gate = new();
    private bool AllowQuestion()
    {
        var key = $"chat:ip:{HttpContext.Connection.RemoteIpAddress}";
        const string total = "chat:global";
        lock (Gate)
        {
            var count = cache.Get<int>(key);
            var all = cache.Get<int>(total);
            if (count >= 12 || all >= 60) return false;
            var now = DateTimeOffset.UtcNow;
            var expires = DateTimeOffset.FromUnixTimeSeconds((now.ToUnixTimeSeconds() / 60 + 1) * 60);
            cache.Set(key, count + 1, expires);
            cache.Set(total, all + 1, expires);
            return true;
        }
    }
}
