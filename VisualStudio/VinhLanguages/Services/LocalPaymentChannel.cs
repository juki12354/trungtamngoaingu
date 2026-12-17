using System.Security.Cryptography;
using System.Text;
using System.Text.Json;

namespace VinhLanguages.Services;

// Only for the local Windows profile. Production uses its own server-side secret store.
internal static class LocalPaymentChannel
{
    public static void Load(ConfigurationManager config)
    {
        var encoded = config["PayOS:ProtectedChannel"];
        if (string.IsNullOrWhiteSpace(encoded) || config["PayOS:Mode"] != "payos") return;
        if (!OperatingSystem.IsWindows()) throw new InvalidOperationException("Kênh cục bộ yêu cầu tài khoản Windows đã cấu hình payOS.");
        try
        {
            var buffer = ProtectedData.Unprotect(Convert.FromBase64String(encoded),
                Encoding.UTF8.GetBytes("VinhLanguages.PayOS.v1"), DataProtectionScope.CurrentUser);
            try
            {
                using var channel = JsonDocument.Parse(buffer);
                var values = new Dictionary<string,string?>();
                foreach (var field in new[] { "ClientId", "ApiKey", "ChecksumKey" })
                {
                    var value = channel.RootElement.GetProperty(field).GetString();
                    if (string.IsNullOrWhiteSpace(value)) throw new CryptographicException();
                    values["PayOS:" + field] = value;
                }
                config.AddInMemoryCollection(values);
            }
            finally { CryptographicOperations.ZeroMemory(buffer); }
        }
        catch (Exception e) when (e is CryptographicException or JsonException or FormatException or KeyNotFoundException)
        {
            throw new InvalidOperationException("Không đọc được kênh payOS. Hãy cấu hình lại với tài khoản Windows hiện tại.");
        }
    }
}
