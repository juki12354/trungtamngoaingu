using System.Globalization;
using System.Text;
using VinhLanguages.Models;

namespace VinhLanguages.Utilities;

public static class Function
{
    private static readonly CultureInfo Vietnamese = CultureInfo.GetCultureInfo("vi-VN");

    // IDs identify records, while the text portion keeps links readable.
    public static string Slug(string title)
    {
        var result = new StringBuilder();
        var separator = false;
        foreach (char c in title.ToLowerInvariant().Replace('đ', 'd').Normalize(NormalizationForm.FormD))
        {
            if (CharUnicodeInfo.GetUnicodeCategory(c) == UnicodeCategory.NonSpacingMark) continue;
            if (char.IsAsciiLetterOrDigit(c))
            {
                if (separator && result.Length > 0) result.Append('-');
                result.Append(c);
                separator = false;
            }
            else separator = true;
        }
        return result.Length > 0 ? result.ToString() : "vinh";
    }

    public static string Money(decimal price) => price == 0 ? "Miễn phí" : price.ToString("N0", Vietnamese) + " ₫";
    public static string CourseLink(Course course) => $"/khoa-hoc/{Slug(course.Name)}-{course.Id}.html";
    public static string BlogLink(Blog blog) => $"/tin-tuc/{Slug(blog.Title)}-{blog.Id}.html";
}
