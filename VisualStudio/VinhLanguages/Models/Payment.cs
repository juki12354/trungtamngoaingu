using Microsoft.EntityFrameworkCore;

namespace VinhLanguages.Models;

public class Payment
{
    public int Id { get; set; }
    public int EnrollmentId { get; set; }
    public Enrollment? Enrollment { get; set; }
    public long OrderCode { get; set; }
    public int Amount { get; set; }
    public bool IsDemo { get; set; }
    public string Status { get; set; } = "Pending";
    public string? PaymentLinkId { get; set; }
    public string? CheckoutUrl { get; set; }
    public string? QrCode { get; set; }
    public string? Reference { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public DateTime ExpiresAt { get; set; } = DateTime.UtcNow.AddMinutes(30);
    public DateTime? PaidAt { get; set; }
    public string Label => Status switch {
        "Paid" => IsDemo ? "Đã thanh toán thử" : "Đã thanh toán",
        "Cancelled" => "Đã hủy",
        "Review" => "Cần đối soát",
        _ => "Chờ thanh toán"
    };
}

public partial class CenterContext
{
    // A pending real transfer holds a seat until payOS confirms cancellation.
    // A browser timeout alone is not proof that no money was received.
    public IQueryable<Enrollment> OccupiedSeats => Enrollments.Where(e =>
        e.Status == "Confirmed" || (e.Status == "Pending" &&
            e.Payments.Any(p => !p.IsDemo && p.Status != "Cancelled")));
}