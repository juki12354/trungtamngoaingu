(() => {
  const form = document.querySelector('[data-check-payos]');
  if (!form) return;
  const payNow = document.querySelector('[data-pay-now]');
  const title = document.querySelector('[data-payment-title]');
  const message = document.querySelector('[data-payment-status]');
  const hasLink = form.dataset.link === 'true';
  const orderCode = form.dataset.orderCode;
  // Use the server's remaining lifetime. A sleeping device may pause performance.now().
  const started = performance.getEntriesByType('navigation')[0]?.responseStart || 0;
  const deadline = performance.timeOrigin + started + Number(form.dataset.validMs);
  const remaining = () => deadline - Math.max(Date.now(), performance.timeOrigin + performance.now());
  let pending = false;

  function hide(text) {
    if (payNow) payNow.hidden = true;
    message.textContent = text;
  }

  function expired() {
    if (remaining() > 0) return false;
    title.textContent = 'Mã QR đã hết hạn';
    hide('Kiểm tra trạng thái giao dịch trước khi tạo mã mới.');
    return true;
  }

  function showCurrent() {
    if (document.hidden || expired()) return;
    if (payNow) payNow.hidden = false;
    message.textContent = 'Trang tự kiểm tra mỗi 15 giây.';
  }

  async function check() {
    if (pending || document.hidden) return;
    pending = true;
    try {
      const response = await fetch(form.action + '?poll=true', {
        method: 'POST', body: new FormData(form), credentials: 'same-origin',
        signal: AbortSignal.timeout(12000)
      });
      if (response.status === 404) {
        hide('Phiên xem đơn đã hết hạn. Hãy đăng nhập hoặc liên hệ trung tâm.');
        return;
      }
      if (!response.ok) throw new Error();
      const result = await response.json();
      if (!result.status || (result.status === 'Pending' && (!result.orderCode || typeof result.link !== 'boolean'))) {
        throw new Error();
      }
      if (result.status !== 'Pending' || String(result.orderCode) !== orderCode || result.link !== hasLink) {
        hide('Đơn đã thay đổi. Đang cập nhật giao dịch…');
        return location.reload();
      }
      if (result.unavailable) throw new Error();
      showCurrent();
    } catch {
      if (!expired()) hide('Chưa kiểm tra được đơn. Hãy kiểm tra lại trước khi chuyển tiền.');
    } finally {
      pending = false;
    }
  }

  function watchDeadline() {
    if (expired()) return;
    setTimeout(watchDeadline, Math.min(remaining() + 1, 2147483647));
  }

  // A bank redirect, tab switch or cached Back navigation is never proof of payment.
  function recheck() {
    hide('Đang kiểm tra giao dịch…');
    expired();
    check();
  }
  document.addEventListener('visibilitychange', recheck);
  window.addEventListener('pageshow', event => { if (event.persisted) recheck(); });
  window.addEventListener('pagehide', () => hide('Đang kiểm tra giao dịch…'));
  watchDeadline();
  if (location.search || expired()) recheck();
  else {
    showCurrent();
    setTimeout(check, 1500);
  }
  setInterval(() => { if (!expired()) check(); }, 15000);
})();
