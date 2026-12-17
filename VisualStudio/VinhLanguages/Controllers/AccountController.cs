using System.Security.Claims;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;
using VinhLanguages.ViewModels;

namespace VinhLanguages.Controllers;

public class AccountController(CenterContext db, IPasswordHasher<Account> hasher) : Controller
{
    [HttpGet("/dang-ky-tai-khoan")]
    public IActionResult Register(string? returnUrl)
    {
        if (User.Identity?.IsAuthenticated == true) return ContinueTo(User, returnUrl);
        return View(new RegisterInput { ReturnUrl = returnUrl });
    }

    [HttpPost("/dang-ky-tai-khoan"), Microsoft.AspNetCore.RateLimiting.EnableRateLimiting("login")]
    public async Task<IActionResult> Register(RegisterInput input)
    {
        if (User.Identity?.IsAuthenticated == true) return ContinueTo(User, input.ReturnUrl);
        if (!ModelState.IsValid) return View(input);

        var account = new Account
        {
            FullName = input.FullName.Trim(),
            Phone = input.Phone,
            Email = input.Email.Trim().ToLowerInvariant(),
            Role = "Student"
        };
        const string inUse = "Email đã được đăng ký. Hãy đăng nhập bằng tài khoản hiện có.";
        if (await db.Accounts.AnyAsync(a => a.Email == account.Email))
        {
            ModelState.AddModelError(nameof(input.Email), inUse);
            return View(input);
        }
        account.PasswordHash = hasher.HashPassword(account, input.Password);
        db.Accounts.Add(account);
        try
        {
            await db.SaveChangesAsync();
        }
        catch (DbUpdateException e) when (DatabaseConflict.Duplicate(e))
        {
            ModelState.AddModelError(nameof(input.Email), inUse);
            return View(input);
        }
        TempData["AccountNotice"] = "Đã tạo tài khoản học viên. Hãy đăng nhập để tiếp tục.";
        return RedirectToAction(nameof(Login), new { input.ReturnUrl });
    }

    [HttpGet("/dang-nhap")]
    public IActionResult Login(string? returnUrl)
    {
        if (User.Identity?.IsAuthenticated == true) return ContinueTo(User, returnUrl);
        return View(new LoginInput { ReturnUrl = returnUrl });
    }

    [HttpPost("/dang-nhap"), Microsoft.AspNetCore.RateLimiting.EnableRateLimiting("login")]
    public async Task<IActionResult> Login(LoginInput input)
    {
        if (User.Identity?.IsAuthenticated == true) return ContinueTo(User, input.ReturnUrl);
        if (!ModelState.IsValid) return View(input);
        var email = input.Email.Trim().ToLowerInvariant();
        var account = await db.Accounts.SingleOrDefaultAsync(a => a.Email == email && a.IsActive);
        var result = account == null ? PasswordVerificationResult.Failed
            : hasher.VerifyHashedPassword(account, account.PasswordHash, input.Password);
        if (account == null || result == PasswordVerificationResult.Failed)
        {
            ModelState.AddModelError("", "Email hoặc mật khẩu chưa đúng, hoặc tài khoản đã bị khóa.");
            return View(input);
        }

        if (result == PasswordVerificationResult.SuccessRehashNeeded)
        {
            account.PasswordHash = hasher.HashPassword(account, input.Password);
            await db.SaveChangesAsync();
        }

        var identity = new ClaimsIdentity(new[]
        {
            new Claim(ClaimTypes.NameIdentifier, account.Id.ToString()),
            new Claim(ClaimTypes.Name, account.FullName),
            new Claim(ClaimTypes.Email, account.Email),
            new Claim(ClaimTypes.MobilePhone, account.Phone),
            new Claim(ClaimTypes.Role, account.Role)
        }, CookieAuthenticationDefaults.AuthenticationScheme);
        var user = new ClaimsPrincipal(identity);
        await HttpContext.SignInAsync(CookieAuthenticationDefaults.AuthenticationScheme, user);
        return ContinueTo(user, input.ReturnUrl);
    }

    [Authorize, HttpPost("/dang-xuat")]
    public async Task<IActionResult> Logout()
    {
        await HttpContext.SignOutAsync(CookieAuthenticationDefaults.AuthenticationScheme);
        HttpContext.Session.Clear();
        return RedirectToAction(nameof(Login));
    }

    private IActionResult ContinueTo(ClaimsPrincipal user, string? returnUrl)
    {
        if (!string.IsNullOrWhiteSpace(returnUrl) && Url.IsLocalUrl(returnUrl))
        {
            var path = Url.Content(returnUrl)!.Split('?')[0].TrimEnd('/');
            if (!path.Equals("/dang-nhap", StringComparison.OrdinalIgnoreCase) &&
                !path.Equals("/dang-ky-tai-khoan", StringComparison.OrdinalIgnoreCase) &&
                (user.IsInRole("Admin") || !path.StartsWith("/Admin", StringComparison.OrdinalIgnoreCase)))
                return LocalRedirect(returnUrl);
        }
        return LocalRedirect(user.IsInRole("Admin") ? "/Admin" : "/hoc-vien");
    }
}
