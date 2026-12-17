using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace VinhLanguages.ViewModels;

// Only accept fields visitors can edit. Roles, amounts and statuses stay on the server.
public class PersonalInfo
{
    [Display(Name = "Họ và tên"), Required(ErrorMessage = "Nhập họ và tên.")]
    [StringLength(120, MinimumLength = 2, ErrorMessage = "Họ tên cần từ 2 đến 120 ký tự.")]
    public string FullName { get; set; } = "";

    [Display(Name = "Số điện thoại"), Required(ErrorMessage = "Nhập số điện thoại.")]
    [RegularExpression(@"^(0|\+84)[0-9]{9,10}$", ErrorMessage = "Ví dụ số hợp lệ 0912345678 hoặc +84912345678.")]
    public string Phone { get; set; } = "";

    [Required(ErrorMessage = "Nhập email."), EmailAddress(ErrorMessage = "Địa chỉ email không hợp lệ.")]
    [StringLength(254, ErrorMessage = "Email tối đa 254 ký tự.")]
    public string Email { get; set; } = "";
}

public class RegisterInput : PersonalInfo
{
    [Display(Name = "Mật khẩu"), DataType(DataType.Password), Required(ErrorMessage = "Nhập mật khẩu.")]
    [StringLength(128, MinimumLength = 10, ErrorMessage = "Mật khẩu cần từ 10 đến 128 ký tự.")]
    public string Password { get; set; } = "";

    [Display(Name = "Nhập lại mật khẩu"), DataType(DataType.Password), Required(ErrorMessage = "Nhập lại mật khẩu.")]
    [Compare(nameof(Password), ErrorMessage = "Hai mật khẩu chưa khớp.")]
    public string ConfirmPassword { get; set; } = "";

    public string? ReturnUrl { get; set; }
}

public class LoginInput
{
    [Required(ErrorMessage = "Nhập email."), EmailAddress(ErrorMessage = "Địa chỉ email không hợp lệ.")]
    [StringLength(254, ErrorMessage = "Email tối đa 254 ký tự.")]
    public string Email { get; set; } = "";

    [Display(Name = "Mật khẩu"), DataType(DataType.Password), Required(ErrorMessage = "Nhập mật khẩu.")]
    [StringLength(128, ErrorMessage = "Mật khẩu tối đa 128 ký tự.")]
    public string Password { get; set; } = "";

    public string? ReturnUrl { get; set; }
}

public class ContactInput : PersonalInfo
{
    [Display(Name = "Chủ đề"), StringLength(200, ErrorMessage = "Chủ đề tối đa 200 ký tự.")]
    public string? Subject { get; set; }

    [Display(Name = "Lời nhắn"), Required(ErrorMessage = "Nhập nội dung liên hệ.")]
    [StringLength(3000, ErrorMessage = "Nội dung tối đa 3.000 ký tự.")]
    public string Message { get; set; } = "";
}

public class EnrollmentInput : PersonalInfo
{
    [Display(Name = "Lớp học"), Required(ErrorMessage = "Chọn lớp muốn đăng ký.")]
    [Range(1, int.MaxValue, ErrorMessage = "Chọn lớp muốn đăng ký.")]
    public int? ClassId { get; set; }

    [Display(Name = "Ngày sinh"), DataType(DataType.Date)]
    public DateTime? Birthday { get; set; }

    [Display(Name = "Ghi chú"), StringLength(2000, ErrorMessage = "Ghi chú tối đa 2.000 ký tự.")]
    public string? Note { get; set; }

    [BindNever, ValidateNever]
    public IReadOnlyList<ClassChoice> Classes { get; set; } = [];
}

public record ClassChoice(int Id, int CourseId, string CourseName, string ClassName, string Teacher,
    DateTime Start, string Schedule, string Campus, string Room, int Tuition, int SeatsLeft,
    string Language, string Image);

public record StudentOverview(IReadOnlyList<Models.Enrollment> Enrollments, IReadOnlyList<Models.TestResult> Results);
