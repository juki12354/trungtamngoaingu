using System.Security.Cryptography;
using Microsoft.AspNetCore.DataProtection;

namespace VinhLanguages.Services;

internal static class GuestCheckout
{
    private static ITimeLimitedDataProtector Protector(HttpContext http, int id) =>
        http.RequestServices.GetRequiredService<IDataProtectionProvider>()
            .CreateProtector("VinhLanguages.GuestCheckout.v1", id.ToString()).ToTimeLimitedDataProtector();

    public static void Grant(HttpContext http, int id)
    {
        var lifetime = TimeSpan.FromHours(1);
        http.Response.Cookies.Append($"Vinh.Guest.{id}", Protector(http,id).Protect("checkout", lifetime),
            new CookieOptions { HttpOnly = true, SameSite = SameSiteMode.Lax, Secure = http.Request.IsHttps,
                MaxAge = lifetime, IsEssential = true, Path = $"/thanh-toan/{id}" });
    }

    public static bool Allows(HttpContext http, int id)
    {
        if (!http.Request.Cookies.TryGetValue($"Vinh.Guest.{id}", out var value) || string.IsNullOrEmpty(value)) return false;
        try { return Protector(http,id).Unprotect(value) == "checkout"; }
        catch (CryptographicException) { return false; }
    }
}
