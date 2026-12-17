using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using System.Net;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.FileProviders;
using Microsoft.Extensions.Hosting;
using VinhLanguages.Services;

// Run offline with dotnet run --project VisualStudio/tests/GatewayChecks.
const long orderCode = 1712345678912;
const int amount = 1000;
const string id = "abc12345-xyz", path = "/hoc-phi/42?a=3&b=2", key = "vng-test-only";
const string link = "https://pay.payos.vn/web/" + id;
var config = new ConfigurationBuilder().AddInMemoryCollection(new Dictionary<string, string?>
{
    ["PayOS:ClientId"] = "test-client", ["PayOS:ApiKey"] = "test-key",
    ["PayOS:ChecksumKey"] = key, ["PayOS:PublicUrl"] = "https://center.example/"
}).Build();
var transport = new FakeTransport();
var gateway = new PayOsGateway(config, transport);

// These reference signatures were generated independently using the React project's @payos/node.
var checkout = new { orderCode, amount, paymentLinkId = id, description = "LUN2ELVK", currency = "VND",
    status = "PENDING", checkoutUrl = link, qrCode = "000201010212-TEST" };
var paid = new { id, orderCode, amount, amountPaid = amount, amountRemaining = 0, status = "PAID",
    transactions = new[] { new { reference = " tx-456 ", amount, description = "Học phí & tiếng Anh", counterAccountName = (string?)null } } };
var notice = new { orderCode, amount, paymentLinkId = id, description = "LUN2ELVK", code = "00", desc = "Thành công",
    currency = "VND", reference = " tx-456 ", accountNumber = "TEST", transactionDateTime = "2026-12-01 15:00:00" };
const string createSignature = "7e3282e2f078a75b28d0b076a076e73eeaf301e70187cc54bd15cf0a675cb137";
const string paidSignature = "08f72e20a8207895659a1d147cd5134dfdfaaf7cda0a5ffbf29718c5f2e2c464";
const string noticeSignature = "c4d09c2cca349d8465fec9f958a6b89fd3d4dafa324eb9443ebadf3943abf9ab";

transport.Post = Response(checkout, createSignature);
var created = await gateway.CreateAsync(orderCode, amount, path);
var post = transport.LastPost;
Check(post.GetProperty("description").GetString() == "LUN2ELVK", "short bank reference");
Check(post.GetProperty("signature").GetString() == "5f13876cf4be85d00f21f734c771b9d0cc1bbe34f159f40ad616ca6745f71b07", "request signature");
Check(created is { Status: "Pending", CheckoutUrl: link, QrCode: "000201010212-TEST" }
    && created.ExpiresAt == DateTimeOffset.FromUnixTimeSeconds(post.GetProperty("expiredAt").GetInt64()).UtcDateTime,
    "authenticated QR and fallback expiry");
transport.Post = Response(new { checkout.orderCode, amount, checkout.paymentLinkId, checkout.currency,
    checkout.status, checkout.checkoutUrl, checkout.qrCode, expiredAt = 1 });
Check((await gateway.CreateAsync(orderCode, amount, path)).QrCode == null, "expired QR suppressed");
transport.Post = Response(checkout with { qrCode = new string('中', 700) });
Check((await gateway.CreateAsync(orderCode, amount, path)).QrCode == null, "oversized QR suppressed");
foreach (var invalid in new[] { checkout with { amount = 2000 }, checkout with { currency = "USD" },
    checkout with { checkoutUrl = "https://untrusted.example/" }, checkout with { orderCode = 123 } })
{
    transport.Post = Response(invalid);
    await Reject(() => gateway.CreateAsync(orderCode, amount, path));
}
await Reject(() => gateway.CreateAsync(orderCode, amount, "//untrusted.example"));
transport.Post = Response(checkout with { qrCode = "replaced-without-new-signature" }, createSignature);
await Reject(() => gateway.CreateAsync(orderCode, amount, path));

transport.Get = Response(paid, paidSignature);
Check(await gateway.SyncAsync(orderCode, amount, id) is { Status: "Paid", Reference: "TX-456", CheckoutUrl: null }, "signed transaction");
await Reject(() => gateway.SyncAsync(orderCode, amount, "other-id"));
await Reject(() => gateway.SyncAsync(orderCode, 2000, id));
transport.Get = Response(paid, new string('0', 64));
await Reject(() => gateway.SyncAsync(orderCode, amount, id));
var pending = new { id, orderCode, amount, amountPaid = 0, amountRemaining = amount, status = "PENDING", transactions = Array.Empty<object>() };
transport.Get = Response(pending);
foreach (var status in new[] { 401, 403, 400, 422, 200 })
{
    transport.PostStatus = (HttpStatusCode)status;
    transport.Post = status is 401 or 403 ? JsonSerializer.SerializeToElement(new { }) :
        JsonSerializer.SerializeToElement(new { code = "01", desc = "Chữ ký không hợp lệ.", data = (object?)null });
    var before = transport.Gets;
    try
    {
        await gateway.CreateAsync(orderCode, amount, path);
        throw new Exception("Explicit refusal was not surfaced");
    }
    catch (PayOsRejectedException) { }
    Check(transport.Gets == before, $"refusal {status} does not perform GET");
}
foreach (var status in new[] { 200, 400, 409, 429, 502 })
{
    transport.PostStatus = (HttpStatusCode)status;
    transport.Post = JsonSerializer.SerializeToElement(new { code = "01", desc = "Order already exists" });
    var before = transport.Gets;
    var recovered = await gateway.CreateAsync(orderCode, amount, path);
    Check(transport.Gets == before + 1 && recovered.LinkId == id, $"ambiguous POST {status} reconciled");
}
transport.PostStatus = HttpStatusCode.OK;
foreach (var ambiguous in new object[] {
    new { code = "00", desc = "invalid signature" },
    new { code = "01", desc = "invalid signature", data = checkout },
    new { code = "01", desc = "invalid signature", success = true },
    new { code = "01", desc = "unknown error" }
})
{
    transport.Post = JsonSerializer.SerializeToElement(ambiguous);
    var before = transport.Gets;
    var recovered = await gateway.CreateAsync(orderCode, amount, path);
    Check(transport.Gets == before + 1 && recovered.LinkId == id, "unconfirmed refusal reconciled");
}
transport.GetStatus = HttpStatusCode.Unauthorized;
try
{
    await gateway.CreateAsync(orderCode, amount, path);
    throw new Exception("Expected a failed reconciliation");
}
catch (PayOsException ex) when (ex is not PayOsRejectedException) { }
transport.GetStatus = HttpStatusCode.OK;
transport.Post = null;
transport.Get = Response(pending);
var postCount = transport.Posts;
Check(await gateway.CreateAsync(orderCode, amount, path) is { Status: "Pending", QrCode: null, CheckoutUrl: link }
    && transport.Posts == postCount + 1, "lost POST recovered via GET");
transport.Get = Response(pending with { status = "EXPIRED" });
Check((await gateway.SyncAsync(orderCode, amount, id)).Status == "Cancelled", "expired linked payment");
foreach (var invalid in new[] { pending with { status = "UNDERPAID", amountPaid = 500 }, pending with { status = "PAID", amountPaid = amount, amountRemaining = 0 },
    pending with { status = "EXPIRED", amountPaid = 100 } })
{
    transport.Get = Response(invalid);
    Check((await gateway.SyncAsync(orderCode, amount, id)).Status == "Review", "ambiguous payment requires review");
}

var verified = gateway.VerifyWebhook(Response(notice, noticeSignature));
Check(verified == new PayOsNotice(orderCode, amount, id, "TX-456", true), "signed webhook");
Check(!gateway.VerifyWebhook(Response(notice with { code = "01" })).Success, "unsigned envelope cannot mark paid");
Check(gateway.VerifyWebhook(Response(notice with { reference = " " })).Reference == null, "missing receipt");
var duplicate = JsonSerializer.Deserialize<JsonElement>(Response(notice, noticeSignature).GetRawText()
    .Replace(@"""amount"":1000", @"""amount"":1,""amount"":1000"));
foreach (var invalid in new[] { Response(notice with { amount = 2 }, noticeSignature), Response(notice with { currency = "USD" }),
    Response(notice with { description = "bad=value" }), Response(notice, "bad"), duplicate, JsonSerializer.SerializeToElement(new { }) })
    await Reject(() => Task.FromResult(gateway.VerifyWebhook(invalid)));
config["PayOS:PublicUrl"] = "http://center.example";
Check(!new PayOsGateway(config, transport).IsConfigured, "requires HTTPS");
var development = new TestEnvironment { EnvironmentName = Environments.Development };
var request = new HttpContextAccessor { HttpContext = new DefaultHttpContext() };
request.HttpContext.Request.Scheme = "http";
foreach (var invalid in new[] {
    "http://center.example", "http://localhost", "http://127.1:5286", "http://localhost:5288",
    "http://[::1]:5287/path", "http://localhost:5286.evil.test", "http://localhost:5286@evil.test",
    "https://user@example.test", "https://example.test?a=3", "https://example.test/#fragment",
    "https://example.test/..", "https://example.test//", "https://example.test\\", "https://example.test:0",
    "https://example.test\r\n", "https://example.test:invalid", "https:relative", "https://", "https://example.test:"
})
{
    config["PayOS:PublicUrl"] = invalid;
    Check(!new PayOsGateway(config, transport, development, request).IsConfigured, "invalid origin");
}
config["PayOS:PublicUrl"] = "http://localhost:5286/";
Check(!new PayOsGateway(config, transport).IsConfigured, "HTTP requires explicit development mode");
Check(!new PayOsGateway(config, transport, new TestEnvironment(), request).IsConfigured, "production rejects HTTP loopback");
var local = new PayOsGateway(config, transport, development, request);
transport.Post = Response(checkout, createSignature);
foreach (var host in new[] { "localhost", "127.0.0.1", "[::1]" })
foreach (var port in new[] { 5286, 5287 })
{
    var authority = $"{host}:{port}";
    request.HttpContext.Request.Host = new HostString(authority);
    await local.CreateAsync(orderCode, amount, path);
    Check(transport.LastPost.GetProperty("returnUrl").GetString() == $"http://{authority}{path}" &&
        transport.LastPost.GetProperty("cancelUrl").GetString() == $"http://{authority}{path}", "profile origin");
}
foreach (var bad in new[] { "evil.example", "localhost.evil.example:5286", "127.0.0.1:9999", "[::1]:5287@evil.example" })
{
    request.HttpContext.Request.Host = new HostString(bad);
    await local.CreateAsync(orderCode, amount, path);
    Check(transport.LastPost.GetProperty("returnUrl").GetString() == "http://localhost:5286" + path, "untrusted Host ignored");
}
config["PayOS:PublicUrl"] = "https://center.example/";
request.HttpContext.Request.Host = new HostString("localhost:5287");
await new PayOsGateway(config, transport, development, request).CreateAsync(orderCode, amount, path);
Check(transport.LastPost.GetProperty("returnUrl").GetString() == "https://center.example" + path, "public origin pinned");
Console.WriteLine("payOS gateway offline checks passed. No network, database or payments used.");

static void Check(bool condition, string label)
{
    if (!condition) throw new Exception("Failed: " + label);
}

static async Task Reject(Func<Task> action)
{
    try { await action(); }
    catch (PayOsException) { return; }
    throw new Exception("Expected PayOsException");
}

// Flat fixtures only. The nested transaction fixture uses the Node SDK's signature above.
static JsonElement Response(object data, string? signature = null)
{
    if (signature == null)
    {
        var fields = JsonSerializer.SerializeToElement(data).EnumerateObject().OrderBy(p => p.Name, StringComparer.Ordinal);
        var message = string.Join('&', fields.Select(p => $"{p.Name}={p.Value}"));
        signature = Convert.ToHexStringLower(HMACSHA256.HashData(Encoding.UTF8.GetBytes(key), Encoding.UTF8.GetBytes(message)));
    }
    return JsonSerializer.SerializeToElement(new { code = "00", success = true, data, signature });
}

sealed class FakeTransport : HttpMessageHandler, IHttpClientFactory
{
    public JsonElement? Post, Get;
    public HttpStatusCode PostStatus = HttpStatusCode.OK, GetStatus = HttpStatusCode.OK;
    public JsonElement LastPost;
    public int Posts, Gets;
    public HttpClient CreateClient(string name) => new(this, disposeHandler: false);

    protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken ct)
    {
        var post = request.Method == HttpMethod.Post;
        var url = "https://api-merchant.payos.vn/v2/payment-requests" + (post ? "" : "/1712345678912");
        if (request.RequestUri?.AbsoluteUri != url || request.Headers.GetValues("x-client-id").Single() != "test-client"
            || request.Headers.GetValues("x-api-key").Single() != "test-key")
            throw new Exception("Unexpected request");
        if (post)
        {
            Posts++;
            LastPost = await request.Content!.ReadFromJsonAsync<JsonElement>(ct);
        }
        else Gets++;
        var body = (post ? Post : Get) ?? throw new HttpRequestException("Simulated disconnect");
        return new HttpResponseMessage(post ? PostStatus : GetStatus) { Content = JsonContent.Create(body) };
    }
}

sealed class TestEnvironment : IHostEnvironment
{
    public string EnvironmentName { get; set; } = Environments.Production;
    public string ApplicationName { get; set; } = "GatewayChecks";
    public string ContentRootPath { get; set; } = "";
    public IFileProvider ContentRootFileProvider { get; set; } = new NullFileProvider();
}
