using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.Encodings.Web;
using System.Text.Json;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Hosting;
using Fields = System.Collections.Generic.SortedDictionary<string, System.Text.Json.JsonElement>;

namespace VinhLanguages.Services;

public sealed record PayOsResult(long OrderCode, int Amount, string LinkId, string Status,
    string? CheckoutUrl, string? QrCode, DateTime? ExpiresAt, string? Reference);
public sealed record PayOsNotice(long OrderCode, int Amount, string LinkId, string? Reference, bool Success);
public class PayOsException(string message = "Chưa xác minh được giao dịch với payOS. Vui lòng kiểm tra lại trước khi chuyển tiền.")
    : Exception(message);
public sealed class PayOsRejectedException()
    : PayOsException("payOS đã từ chối yêu cầu tạo đơn. Vui lòng liên hệ trung tâm để kiểm tra kênh thanh toán.");

public sealed class PayOsGateway(IConfiguration config, IHttpClientFactory clients,
    IHostEnvironment? environment = null, IHttpContextAccessor? context = null)
{
    private const string Endpoint = "https://api-merchant.payos.vn/v2/payment-requests";
    private const string Checkout = "https://pay.payos.vn/web/";
    private readonly string clientId = config["PayOS:ClientId"]?.Trim() ?? "";
    private readonly string apiKey = config["PayOS:ApiKey"]?.Trim() ?? "";
    private readonly string checksumKey = config["PayOS:ChecksumKey"]?.Trim() ?? "";
    private readonly string? origin = ConfiguredOrigin(config["PayOS:PublicUrl"], environment);

    public bool IsConfigured => clientId.Length > 0 && apiKey.Length > 0 && checksumKey.Length > 0
        && origin != null;

    private static bool LocalProfile(string value) => value.ToLowerInvariant() is
        "http://localhost:5286" or "http://localhost:5287" or
        "http://127.0.0.1:5286" or "http://127.0.0.1:5287" or
        "http://[::1]:5286" or "http://[::1]:5287";

    private static string? ConfiguredOrigin(string? value, IHostEnvironment? environment)
    {
        if (string.IsNullOrEmpty(value)) return null;
        if (value.EndsWith('/')) value = value[..^1];
        if (environment?.IsDevelopment() == true && LocalProfile(value)) return value;
        const string prefix = "https://";
        if (!value.StartsWith(prefix, StringComparison.OrdinalIgnoreCase)
            || !Uri.TryCreate(value, UriKind.Absolute, out var uri) || !uri.IsWellFormedOriginalString()
            || uri.UserInfo.Length != 0 || uri.Port == 0 || value.EndsWith(':')
            || value.Contains('@') || value.Contains('\\') || value.Any(char.IsWhiteSpace)
            || value.AsSpan(prefix.Length).IndexOfAny('/', '?', '#') >= 0)
            return null;
        return uri.GetLeftPart(UriPartial.Authority);
    }

    // A guest's cookie is bound to the hostname they actually opened in Visual Studio.
    // Never derive a public return URL from the Host or forwarded headers.
    private string ReturnOrigin()
    {
        if (origin == null) throw new PayOsException();
        if (LocalProfile(origin) && context?.HttpContext?.Request is { } request)
        {
            var candidate = $"{request.Scheme}://{request.Host.Value}";
            if (LocalProfile(candidate)) return candidate;
        }
        return origin;
    }

    public async Task<PayOsResult> CreateAsync(long orderCode, int amount, string returnPath,
        CancellationToken ct = default)
    {
        CheckOrder(orderCode, amount);
        if (!returnPath.StartsWith('/') || returnPath.StartsWith("//", StringComparison.Ordinal)
            || returnPath.Contains('\\') || returnPath.Any(char.IsControl))
            throw new PayOsException();

        var returnUrl = ReturnOrigin() + returnPath;
        var description = BankDescription(orderCode);
        var expiredAt = DateTimeOffset.UtcNow.AddMinutes(30).ToUnixTimeSeconds();
        // payOS signs exactly these five fields, in this order, without URL encoding.
        var input = FormattableString.Invariant($"amount={amount}&cancelUrl={returnUrl}&description={description}&orderCode={orderCode}&returnUrl={returnUrl}");
        var signature = Convert.ToHexStringLower(Sign(input));
        var payload = new { orderCode, amount, description, returnUrl, cancelUrl = returnUrl, expiredAt, signature };
        Fields data;
        try
        {
            data = await SendAsync(HttpMethod.Post, Endpoint, payload, ct);
        }
        catch (PayOsException ex) when (ex is not PayOsRejectedException && !ct.IsCancellationRequested)
        {
            // The POST may have reached payOS. Recover only by a signed GET for the same order.
            return await SyncAsync(orderCode, amount, null, ct);
        }

        var id = LinkId(data, "paymentLinkId");
        if (Number(data, "orderCode") != orderCode || Number(data, "amount") != amount
            || Text(data, "currency") != "VND" || Text(data, "status") != "PENDING"
            || Text(data, "checkoutUrl") != Checkout + id)
            throw new PayOsException();

        var expiry = data.GetValueOrDefault("expiredAt").ValueKind is JsonValueKind.Null or JsonValueKind.Undefined
            ? expiredAt : Number(data, "expiredAt");
        DateTime? deadline = expiry is > 0 and <= 9_999_999_999
            ? DateTimeOffset.FromUnixTimeSeconds(expiry.Value).UtcDateTime : null;
        var qr = Text(data, "qrCode");
        if (!(deadline > DateTime.UtcNow) || string.IsNullOrWhiteSpace(qr) || Encoding.UTF8.GetByteCount(qr) > 2000)
            qr = null;
        return new(orderCode, amount, id, "Pending", Checkout + id, qr, deadline, null);
    }

    public async Task<PayOsResult> SyncAsync(long orderCode, int amount, string? linkId,
        CancellationToken ct = default)
    {
        CheckOrder(orderCode, amount);
        var url = Endpoint + "/" + orderCode.ToString(CultureInfo.InvariantCulture);
        var data = await SendAsync(HttpMethod.Get, url, null, ct);
        var id = LinkId(data, "id");
        if ((linkId != null && linkId != id) || Number(data, "orderCode") != orderCode
            || Number(data, "amount") != amount || (data.ContainsKey("currency") && Text(data, "currency") != "VND"))
            throw new PayOsException();

        var paid = Number(data, "amountPaid");
        var remaining = Number(data, "amountRemaining");
        var transactions = data.GetValueOrDefault("transactions");
        var count = transactions.ValueKind == JsonValueKind.Array ? transactions.GetArrayLength() : -1;
        var status = Text(data, "status");
        string? reference = null;
        var result = "Review";
        if (status == "PAID" && paid == amount && remaining == 0 && count == 1)
        {
            var transaction = ReadFields(transactions[0]);
            if (Number(transaction, "amount") == amount && Reference(transaction) is { } receipt)
            {
                reference = receipt;
                result = "Paid";
            }
        }
        else if (paid == 0 && count == 0)
        {
            result = status switch
            {
                "PENDING" or "PROCESSING" when remaining == amount => "Pending",
                "CANCELLED" or "EXPIRED" or "FAILED" => "Cancelled",
                _ => "Review"
            };
        }
        // GET has no bank QR. The caller keeps the original QR until expiry while pending.
        return new(orderCode, amount, id, result, result == "Pending" ? Checkout + id : null, null, null, reference);
    }

    public PayOsNotice VerifyWebhook(JsonElement body)
    {
        try
        {
            // Only data is signed. Neither success in the envelope nor the return URL is evidence.
            var data = Verify(body, webhook: true);
            foreach (var key in new[] { "description", "accountNumber", "reference", "transactionDateTime", "code", "desc" })
                if (Text(data, key) == null) throw new PayOsException();
            foreach (var key in new[] { "counterAccountBankId", "counterAccountBankName", "counterAccountName",
                "counterAccountNumber", "virtualAccountName", "virtualAccountNumber" })
                if (data.TryGetValue(key, out var item) && item.ValueKind is not (JsonValueKind.Null or JsonValueKind.String))
                    throw new PayOsException();
            var order = Number(data, "orderCode");
            var amount = Number(data, "amount");
            if (order is not > 0 || amount is not (> 0 and <= int.MaxValue) || Text(data, "currency") != "VND")
                throw new PayOsException();
            return new(order.Value, (int)amount.Value, LinkId(data, "paymentLinkId"), Reference(data), Text(data, "code") == "00");
        }
        catch (Exception ex) when (ex is PayOsException or JsonException or InvalidOperationException)
        {
            throw new PayOsException("Chữ ký hoặc dữ liệu webhook không hợp lệ.");
        }
    }

    private async Task<Fields> SendAsync(HttpMethod method, string url, object? payload, CancellationToken ct)
    {
        using var client = clients.CreateClient("PayOS");
        client.Timeout = TimeSpan.FromSeconds(10);
        client.MaxResponseContentBufferSize = 256 * 1024;
        using var request = new HttpRequestMessage(method, url);
        try
        {
            request.Headers.Add("x-client-id", clientId);
            request.Headers.Add("x-api-key", apiKey);
            if (payload != null) request.Content = JsonContent.Create(payload);
            using var response = await client.SendAsync(request, ct);
            if (method == HttpMethod.Post && (int)response.StatusCode is 401 or 403)
                throw new PayOsRejectedException();
            using var document = JsonDocument.Parse(await response.Content.ReadAsByteArrayAsync(ct));
            if (method == HttpMethod.Post && (int)response.StatusCode is 200 or 400 or 422 &&
                ExplicitRejection(document.RootElement)) throw new PayOsRejectedException();
            response.EnsureSuccessStatusCode();
            return Verify(document.RootElement, webhook: false);
        }
        catch (Exception ex) when (!ct.IsCancellationRequested && ex is HttpRequestException or OperationCanceledException
            or IOException or JsonException or FormatException or InvalidOperationException)
        {
            // Do not include request headers, bank information or upstream error text.
            throw new PayOsException();
        }
    }

    // Business errors can arrive over HTTP 200. Do not release a hold on a generic nonzero
    // code, a duplicate order, a malformed response or a failed signature check.
    private static bool ExplicitRejection(JsonElement body)
    {
        var fields = ReadFields(body);
        if (!int.TryParse(Text(fields, "code"), NumberStyles.None, CultureInfo.InvariantCulture, out var code)
            || code <= 0 || fields.GetValueOrDefault("success").ValueKind is not (JsonValueKind.False or JsonValueKind.Undefined) ||
            fields.GetValueOrDefault("data").ValueKind is not (JsonValueKind.Null or JsonValueKind.Undefined))
            return false;
        return Text(fields, "desc")?.Trim().TrimEnd('.').ToLowerInvariant() is
            "invalid signature" or "signature is invalid" or "chữ ký không hợp lệ" or
            "invalid api key" or "invalid client id" or "unauthorized" or "forbidden" or
            "thông tin xác thực không hợp lệ" or "invalid request data" or "validation failed" or
            "dữ liệu không hợp lệ" or "dữ liệu truyền vào không hợp lệ";
    }

    private Fields Verify(JsonElement body, bool webhook)
    {
        var envelope = ReadFields(body);
        var signature = Text(envelope, "signature");
        if (!IsConfigured || (!webhook && Text(envelope, "code") != "00")
            || signature is not { Length: 64 } || !signature.All(char.IsAsciiHexDigit))
            throw new PayOsException();
        // Clone so the fields survive disposal of the HTTP response document.
        var data = ReadFields(envelope.GetValueOrDefault("data").Clone());
        var canonical = string.Join('&', data.Select(p => p.Key + "=" + SignedValue(p.Value, webhook)));
        if (!CryptographicOperations.FixedTimeEquals(Sign(canonical), Convert.FromHexString(signature)))
            throw new PayOsException();
        return data;
    }

    // Match @payos/node. Sort keys within each transaction while preserving transaction order.
    private static readonly JsonSerializerOptions SignatureJson = new() { Encoder = JavaScriptEncoder.UnsafeRelaxedJsonEscaping };
    private static string SignedValue(JsonElement value, bool webhook)
    {
        if (value.ValueKind == JsonValueKind.Null) return "";
        if (value.ValueKind == JsonValueKind.String)
        {
            var text = value.GetString()!;
            if (webhook && text.Contains('=')) throw new PayOsException();
            return text is "null" or "undefined" ? "" : text;
        }
        if (value.ValueKind == JsonValueKind.Number && value.TryGetInt64(out var number)
            && number is >= -9_007_199_254_740_991 and <= 9_007_199_254_740_991)
            return number.ToString(CultureInfo.InvariantCulture);
        if (!webhook && value.ValueKind == JsonValueKind.Array)
            return JsonSerializer.Serialize(value.EnumerateArray().Select(ReadFields), SignatureJson);
        throw new PayOsException();
    }

    private static Fields ReadFields(JsonElement element)
    {
        if (element.ValueKind != JsonValueKind.Object) throw new PayOsException();
        var fields = new Fields(StringComparer.Ordinal);
        foreach (var prop in element.EnumerateObject())
            if (prop.Name is "" or "__proto__" || prop.Name.Any(c => !char.IsAsciiLetterOrDigit(c) && c != '_')
                || !fields.TryAdd(prop.Name, prop.Value))
                throw new PayOsException();
        return fields;
    }

    private byte[] Sign(string text) => HMACSHA256.HashData(Encoding.UTF8.GetBytes(checksumKey), Encoding.UTF8.GetBytes(text));

    private static string? Text(Fields data, string key) =>
        data.TryGetValue(key, out var v) && v.ValueKind == JsonValueKind.String ? v.GetString() : null;

    private static long? Number(Fields data, string key) =>
        data.TryGetValue(key, out var v) && v.ValueKind == JsonValueKind.Number && v.TryGetInt64(out var n) ? n : null;

    private static string? Reference(Fields data)
    {
        var value = Text(data, "reference")?.Trim();
        return value is { Length: > 0 and <= 150 } and not ("null" or "undefined") && !value.Any(char.IsControl)
            ? value.ToUpperInvariant() : null;
    }

    private static string LinkId(Fields data, string key)
    {
        var value = Text(data, key);
        return value is { Length: >= 8 and <= 100 } && value.All(c => char.IsAsciiLetterOrDigit(c) || c is '-' or '_')
            ? value : throw new PayOsException();
    }

    private void CheckOrder(long orderCode, int amount)
    {
        if (!IsConfigured || orderCode is <= 0 or >= 101_559_956_668_416 || amount <= 0)
            throw new PayOsException();
    }

    // Some bank connections allow nine characters, i.e. order codes below 36^9.
    private static string BankDescription(long orderCode)
    {
        const string digits = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
        var value = "";
        for (; orderCode > 0; orderCode /= 36) value = digits[(int)(orderCode % 36)] + value;
        return value;
    }
}
