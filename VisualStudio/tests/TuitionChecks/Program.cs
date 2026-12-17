// Local SQL Express only. No bank, external network, credentials or real enrollment involved.
using System.Net;
using System.Net.Http.Json;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;
using Microsoft.AspNetCore.Builder;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging.Abstractions;
using Microsoft.AspNetCore.Hosting;
using VinhLanguages.Models;
using VinhLanguages.Services;

var connection = @"Server=.\SQLEXPRESS01;Database=VinhLanguages_Practice;Integrated Security=True;TrustServerCertificate=True";
await using var db = new CenterContext(new DbContextOptionsBuilder<CenterContext>().UseSqlServer(connection).Options);
var config = new ConfigurationBuilder().AddInMemoryCollection(new Dictionary<string,string?> {
    ["PayOS:Mode"]="payos", ["PayOS:PublicUrl"]="https://example.test", ["PayOS:ClientId"]="local-test",
    ["PayOS:ApiKey"]="local-test", ["PayOS:ChecksumKey"]=Fake.Key
}).Build();
var fake = new Fake();
var gateway = new PayOsGateway(config, fake);
var tuition = new TuitionService(db, gateway, config, WebApplication.CreateBuilder().Environment);
var email = $"tuition-check-{Guid.NewGuid():N}@example.test";
var today = DateTime.UtcNow.AddHours(7).Date;
var slot = await db.Classes.FirstAsync(c=> c.IsActive && c.Course!.IsActive && c.StartDate >= today &&
    db.OccupiedSeats.Count(e=>e.ClassId == c.Id) < c.Capacity);
var row = new Enrollment {
    FullName="Automated integration test", Email=email, Phone="0000000000", Tuition=1000, ClassId=slot.Id
};
try
{
    db.Enrollments.Add(row);
    await db.SaveChangesAsync();
    fake.Refuse = true;
    Assert(await tuition.Start(row.Id) != null, "explicit payOS rejection");
    Assert(!await db.OccupiedSeats.AnyAsync(e => e.Id == row.Id), "first rejection releases seat");
    Assert(!await tuition.Current(row.Id).AnyAsync(), "no rejected checkout active");
    fake.Refuse = false;
    var issue = await tuition.Start(row.Id);
    Assert(issue == null, issue ?? "");
    var bill = await tuition.Current(row.Id).SingleAsync();
    Assert(bill.OrderCode is >= 10_000_000_000_000 and < 20_000_000_000_000, "disjoint from React");
    Assert(bill.PaymentLinkId == fake.Link && bill.QrCode == "qr-test" && !bill.IsDemo, "signed checkout");
    Assert(await db.OccupiedSeats.AnyAsync(e => e.Id == row.Id), "reserved pending seat");
    await tuition.Start(row.Id);
    Assert(fake.Creates == 1, "duplicate checkout");
    await tuition.Simulate(row.Id, bill.OrderCode, true);
    Assert((await tuition.Current(row.Id).SingleAsync()).Status == "Pending", "blocked demo action");
    var receipt = $"TEST{Guid.NewGuid():N}".ToUpperInvariant();
    var notice = new PayOsNotice(bill.OrderCode, 1000, fake.Link, receipt, true);
    try
    {
        await tuition.Receive(notice with { LinkId = "otherlink" });
        throw new Exception("mismatched link accepted");
    }
    catch (PayOsException) { }
    await tuition.Receive(notice with { Amount = 1 });
    Assert((await tuition.Current(row.Id).SingleAsync()).Status == "Review", "wrong amount");
    // Reconcile only this test order while its QR is still valid, with no open browser tab.
    await db.Payments.Where(p => p.Id == bill.Id).ExecuteUpdateAsync(s => s
        .SetProperty(p=>p.Status,"Pending").SetProperty(p=>p.CreatedAt, DateTime.UtcNow.AddMinutes(-2)));
    fake.Receipt = receipt;
    var services = new ServiceCollection();
    services.AddSingleton<IConfiguration>(config);
    services.AddSingleton<IWebHostEnvironment>(WebApplication.CreateBuilder().Environment);
    services.AddSingleton(gateway);
    services.AddSingleton(db);
    services.AddScoped<TuitionService>();
    await using var provider = services.BuildServiceProvider();
    using var worker = new PaymentReconciliation(provider.GetRequiredService<IServiceScopeFactory>(),
        NullLogger<PaymentReconciliation>.Instance);
    await worker.ReconcileBatch(bill.Id - 1, 1, CancellationToken.None);
    Assert(fake.Reads == 1 && (await tuition.Current(row.Id).SingleAsync()).Status == "Paid", "closed browser reconciliation");
    await tuition.Receive(notice);
    var paid = await tuition.Current(row.Id).SingleAsync();
    Assert(paid.Status == "Paid" && paid.PaidAt != null && paid.Reference == receipt && paid.QrCode == null,
        "idempotent settlement");
    Assert((await db.Enrollments.AsNoTracking().SingleAsync(e=>e.Id==row.Id)).Status == "Pending", "separate class approval");
    Console.WriteLine("PASS: SQL checkout, hold, amount and link checks, demo isolation, settlement replay, independent class approval");
}
finally
{
    if (row.Id > 0)
    {
        await using var tx = await db.Database.BeginTransactionAsync();
        await db.Payments.Where(p=>p.EnrollmentId==row.Id && p.Enrollment!.Email==email).ExecuteDeleteAsync();
        await db.Enrollments.Where(e=>e.Id==row.Id && e.Email==email).ExecuteDeleteAsync();
        await tx.CommitAsync();
    }
}

static void Assert(bool condition, string reason)
{
    if (!condition) throw new InvalidOperationException(reason);
}

sealed class Fake : HttpMessageHandler, IHttpClientFactory
{
    public const string Key = "test-signing-only";
    public string Link { get; } = Guid.NewGuid().ToString("N");
    public int Creates { get; private set; }
    public bool Refuse { get; set; }
    public string? Receipt { get; set; }
    public int Reads { get; private set; }
    private long code;
    public HttpClient CreateClient(string name) => new(this, disposeHandler:false);
    protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage req, CancellationToken cancel)
    {
        if (req.Method == HttpMethod.Get && Receipt != null && req.RequestUri!.AbsolutePath.EndsWith("/" + code))
        {
            Reads++;
            var payment = new { id=Link, orderCode=code, amount=1000, amountPaid=1000, amountRemaining=0,
                status="PAID", transactions=new[] {new { amount=1000, reference=Receipt }} };
            var fields = JsonSerializer.SerializeToElement(payment).EnumerateObject().OrderBy(x=>x.Name, StringComparer.Ordinal);
            string canonical = string.Join("&", fields.Select(x=>x.Name+"="+x.Value));
            string mac = Convert.ToHexString(HMACSHA256.HashData(Encoding.UTF8.GetBytes(Key), Encoding.UTF8.GetBytes(canonical)));
            return new HttpResponseMessage(HttpStatusCode.OK) { Content=JsonContent.Create(new { code="00", data=payment, signature=mac }) };
        }
        if (req.Method != HttpMethod.Post) throw new InvalidOperationException("expected a checkout request");
        if (Refuse) return new HttpResponseMessage(HttpStatusCode.Unauthorized);
        Creates++;
        var body = await req.Content!.ReadFromJsonAsync<JsonElement>(cancel);
        code=body.GetProperty("orderCode").GetInt64();
        var data = new SortedDictionary<string,object>(StringComparer.Ordinal) {
            ["amount"]=body.GetProperty("amount").GetInt32(), ["orderCode"]=body.GetProperty("orderCode").GetInt64(),
            ["currency"]="VND", ["status"]="PENDING", ["paymentLinkId"]=Link,
            ["checkoutUrl"]="https://pay.payos.vn/web/" + Link, ["qrCode"]="qr-test"
        };
        string input = string.Join("&", data.Select(kv=>kv.Key+"="+kv.Value));
        string signature=Convert.ToHexString(HMACSHA256.HashData(Encoding.UTF8.GetBytes(Key), Encoding.UTF8.GetBytes(input)));
        return new HttpResponseMessage(HttpStatusCode.OK) { Content=JsonContent.Create(new { code="00", data, signature }) };
    }
}
