using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace VinhLanguages.Models;

public partial class CenterContext
{
    public DbSet<HostedImage> HostedImages => Set<HostedImage>();
}

// Only PostgreSQL stores uploads in the database. SQL Server keeps the local file library.
[Table("tb_HostedImage"), Index(nameof(Url), IsUnique = true)]
public class HostedImage
{
    public int Id { get; set; }
    [MaxLength(44)] public string Url { get; set; } = "";
    public byte[] Content { get; set; } = [];
}
