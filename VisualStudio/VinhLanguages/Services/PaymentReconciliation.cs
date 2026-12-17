using Microsoft.EntityFrameworkCore;
using VinhLanguages.Models;

namespace VinhLanguages.Services;

// The React site keeps its existing webhook. On localhost, reconcile MVC's own orders
// directly with payOS even when the checkout tab is closed or the application restarts.
public sealed class PaymentReconciliation(IServiceScopeFactory scopes, ILogger<PaymentReconciliation> logger) : BackgroundService
{
    protected override async Task ExecuteAsync(CancellationToken stoppingToken)
    {
        using var timer = new PeriodicTimer(TimeSpan.FromSeconds(30));
        int after = 0;
        do
        {
            try
            {
                after = await ReconcileBatch(after, 12, stoppingToken);
            }
            catch (Exception ex) when (!stoppingToken.IsCancellationRequested)
            {
                logger.LogWarning("Chưa thể kiểm tra đơn payOS ({Kind}). Sẽ thử lại.", ex.GetType().Name);
            }
        } while (await timer.WaitForNextTickAsync(stoppingToken));
    }

    public async Task<int> ReconcileBatch(int after, int count, CancellationToken stoppingToken)
    {
        using var scope = scopes.CreateScope();
        var tuition = scope.ServiceProvider.GetRequiredService<TuitionService>();
        if (!tuition.Live) return 0;
        var db = scope.ServiceProvider.GetRequiredService<CenterContext>();
        var earliest = DateTime.UtcNow.AddSeconds(-20);
        var rows = await db.Payments.AsNoTracking().Where(p => !p.IsDemo && p.Id > after &&
                p.Status == "Pending" && p.CreatedAt <= earliest)
            .OrderBy(p => p.Id).Take(count).ToListAsync(stoppingToken);
        foreach (var bill in rows)
        {
            stoppingToken.ThrowIfCancellationRequested();
            await tuition.Sync(bill);
        }
        return rows.Count < count ? 0 : rows[^1].Id;
    }
}
