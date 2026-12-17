using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.DataProtection;
using System.Security.Cryptography.X509Certificates;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using Microsoft.EntityFrameworkCore;
using System.Threading.RateLimiting;
using VinhLanguages.Data;
using VinhLanguages.Models;
using VinhLanguages.Services;

var builder = WebApplication.CreateBuilder(args);
var render = builder.Configuration["RENDER"] == "true";
if (render)
{
    if (!builder.Environment.IsProduction())
        throw new InvalidOperationException("Render yêu cầu môi trường Production.");
    builder.Configuration.AddJsonFile("/etc/secrets/vinh-mvc.json", optional: false, reloadOnChange: false);
    var hostname = Environment.GetEnvironmentVariable("RENDER_EXTERNAL_HOSTNAME");
    if (Uri.CheckHostName(hostname) != UriHostNameType.Dns)
        throw new InvalidOperationException("Thiếu tên miền Render.");
    builder.Configuration["AllowedHosts"] = hostname + ";localhost;127.0.0.1";
    builder.Configuration["PayOS:PublicUrl"] = "https://" + hostname;
    var port = builder.Configuration.GetValue("PORT", 10000);
    builder.Configuration["HTTP_PORTS"] = "";
    builder.WebHost.UseUrls($"http://0.0.0.0:{port}");
}
if (builder.Environment.IsDevelopment())
    LocalPaymentChannel.Load(builder.Configuration);
var postgres = builder.Configuration.GetConnectionString("Postgres");
var usePostgres = !string.IsNullOrWhiteSpace(postgres);
if (render && !usePostgres) throw new InvalidOperationException("Render cần PostgreSQL.");
if (render)
{
    // Neon uses verified TLS and SCRAM. Avoid an unused Kerberos probe in the Linux image.
    postgres = new Npgsql.NpgsqlConnectionStringBuilder(postgres!)
    {
        SslMode = Npgsql.SslMode.VerifyFull,
        GssEncryptionMode = Npgsql.GssEncryptionMode.Disable
    }.ConnectionString;
}
var connection = usePostgres ? postgres! : builder.Configuration.GetConnectionString("DefaultConnection")
    ?? throw new InvalidOperationException("Thiếu chuỗi kết nối cơ sở dữ liệu.");
builder.Services.AddDbContext<CenterContext>(o =>
{
    if (usePostgres) o.UseNpgsql(connection);
    else o.UseSqlServer(connection);
});
if (render)
{
    // Cookie keys must survive container replacement. Keep the wrapping certificate off the database.
    var certificate = X509CertificateLoader.LoadPkcs12(
        Convert.FromBase64String(builder.Configuration["DataProtectionCertificate"]
            ?? throw new InvalidOperationException("Thiếu chứng chỉ bảo vệ cookie.")),
        null, X509KeyStorageFlags.EphemeralKeySet);
    builder.Services.AddDataProtection().SetApplicationName("VinhLanguages.Mvc")
        .PersistKeysToDbContext<CenterContext>().ProtectKeysWithCertificate(certificate);
    builder.Services.AddAntiforgery(o => o.Cookie.SecurePolicy = CookieSecurePolicy.Always);
}
builder.Services.AddControllersWithViews(o => o.Filters.Add(new AutoValidateAntiforgeryTokenAttribute()));
builder.Services.AddScoped<IPasswordHasher<Account>, PasswordHasher<Account>>();
builder.Services.AddDistributedMemoryCache();
builder.Services.AddHttpContextAccessor();
builder.Services.AddRateLimiter(options =>
{
    options.RejectionStatusCode = StatusCodes.Status429TooManyRequests;
    options.AddPolicy("login", http => RateLimitPartition.GetFixedWindowLimiter(
        http.Connection.RemoteIpAddress?.ToString() ?? "local", _ => new FixedWindowRateLimiterOptions
        {
            PermitLimit = 15, Window = TimeSpan.FromMinutes(1), AutoReplenishment = true, QueueLimit = 0
        }));
    options.AddPolicy("checkout", http => RateLimitPartition.GetFixedWindowLimiter(
        http.Connection.RemoteIpAddress?.ToString() ?? "local", _ => new FixedWindowRateLimiterOptions
        {
            PermitLimit = 10, Window = TimeSpan.FromMinutes(1), AutoReplenishment = true, QueueLimit = 0
        }));
});
builder.Services.AddHttpClient();
builder.Services.AddHttpClient("Gemini").ConfigurePrimaryHttpMessageHandler(() =>
    new HttpClientHandler { AllowAutoRedirect = false, UseCookies = false });
builder.Services.AddHttpClient("PayOS").ConfigurePrimaryHttpMessageHandler(() =>
    new HttpClientHandler { AllowAutoRedirect = false, UseCookies = false });
builder.Services.AddMemoryCache();
builder.Services.AddScoped<GeminiChat>();
builder.Services.AddScoped<PayOsGateway>();
builder.Services.AddScoped<TuitionService>();
if (builder.Configuration["PayOS:Mode"] == "payos")
    builder.Services.AddHostedService<PaymentReconciliation>();
builder.Services.AddSession(o =>
{
    o.Cookie.Name = "VinhLanguages.Session";
    o.Cookie.HttpOnly = true;
    o.IdleTimeout = TimeSpan.FromMinutes(60);
});
builder.Services.AddAuthentication(CookieAuthenticationDefaults.AuthenticationScheme).AddCookie(o =>
{
    o.LoginPath = "/dang-nhap";
    o.AccessDeniedPath = "/khong-du-quyen";
    o.Cookie.Name = "VinhLanguages.Account";
    o.Cookie.HttpOnly = true;
    o.Cookie.SameSite = SameSiteMode.Lax;
    o.ExpireTimeSpan = TimeSpan.FromHours(8);
});
builder.Services.AddAuthorization();

var app = builder.Build();
if (app.Environment.IsDevelopment() && args.Contains("--check-payos"))
{
    // A read-only check against a known order, never a POST or an update to local tuition.
    using var scope = app.Services.CreateScope();
    var gateway = scope.ServiceProvider.GetRequiredService<PayOsGateway>();
    if (!gateway.IsConfigured) { Console.Error.WriteLine("Chưa cấu hình payOS."); Environment.ExitCode = 1; return; }
    Console.WriteLine("Nhập mã đơn và số tiền của một đơn payOS có sẵn, cách nhau bằng khoảng trắng.");
    var values = Console.ReadLine()?.Split(' ', StringSplitOptions.RemoveEmptyEntries);
    if (values is not { Length: 2 } || !long.TryParse(values[0], out var order) || !int.TryParse(values[1], out var amount))
    { Environment.ExitCode = 1; return; }
    try
    {
        var result = await gateway.SyncAsync(order, amount, null);
        Console.WriteLine($"payOS OK. Chữ ký, mã đơn và số tiền hợp lệ. Trạng thái {result.Status}.");
    }
    catch (PayOsException) { Console.Error.WriteLine("Không thể xác thực đơn payOS."); Environment.ExitCode = 1; }
    return;
}
if (usePostgres)
    await PostgresDatabase.Initialize(app.Services, builder.Configuration);
else if (app.Environment.IsDevelopment() && !args.Contains("--skip-setup"))
    await PracticeDatabase.Initialize(app.Services, connection, app.Environment.ContentRootPath);
if (args.Contains("--setup-only")) return;
if (render)
{
    app.Use(async (http, next) =>
    {
        // Render terminates TLS before the container. Do not trust a client-supplied Host.
        http.Request.Scheme = Uri.UriSchemeHttps;
        if (System.Net.IPAddress.TryParse(http.Request.Headers["X-Forwarded-For"].ToString()
            .Split(',')[^1].Trim(), out var clientIp)) http.Connection.RemoteIpAddress = clientIp;
        http.Response.Headers["X-Content-Type-Options"] = "nosniff";
        http.Response.Headers["Referrer-Policy"] = "strict-origin-when-cross-origin";
        await next();
    });
    app.UseHsts();
}
if (!app.Environment.IsDevelopment() || app.Configuration["PayOS:Mode"] == "payos") app.UseExceptionHandler("/loi");
app.UseStaticFiles();
app.UseRouting();
app.UseRateLimiter();
app.UseSession();
app.UseAuthentication();
app.UseAuthorization();
app.MapGet("/api/health", () => Results.Ok(new { status = "ok", app = "VinhLanguages.Mvc" }));
app.MapControllerRoute("areas", "{area:exists}/{controller=Home}/{action=Index}/{id?}");
app.MapControllerRoute("default", "{controller=Home}/{action=Index}/{id?}");
app.Run();
