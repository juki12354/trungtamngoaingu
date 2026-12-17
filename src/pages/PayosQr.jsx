import { useEffect, useEffectEvent, useRef, useState } from "react";
import { ExternalLink, RefreshCw } from "lucide-react";
import { QRCodeSVG } from "qrcode.react";
import { money } from "../lib";
import "./StudentPayments.css";

// Match the hosted checkout URLs verified by the server.
export function payosCheckoutUrl(url) {
  return typeof url === "string" &&
    /^https:\/\/pay\.payos\.vn\/web\/[a-zA-Z0-9_-]{8,100}$/.test(url)
    ? url
    : null;
}

export function PayosQr({ fee, reload, onCheck, onRetry, busy = false }) {
  const panel = useRef(null);
  const pending = fee.provider === "payos" && fee.status === "pending";
  const deadline = fee.qrExpiresAt ? Date.parse(fee.qrExpiresAt) : Infinity;
  const [now, setNow] = useState(Date.now);
  const expired = !(deadline > now);
  const checkout = payosCheckoutUrl(fee.checkoutUrl);
  const showQr = !expired && Boolean(fee.qrCode);

  useEffect(() => {
    if (!showQr || !panel.current) return;
    const top = panel.current.getBoundingClientRect().top;
    if (top < 80 || top > window.innerHeight * 0.4)
      panel.current.scrollIntoView({ block: "start" });
  }, [showQr, fee.orderCode]);

  useEffect(() => {
    if (!pending || expired || !Number.isFinite(deadline)) return;
    const timer = setTimeout(() => setNow(deadline), deadline - Date.now());
    return () => clearTimeout(timer);
  }, [pending, expired, deadline]);

  // Read our server's webhook result. Only the explicit check contacts payOS.
  const refresh = useEffectEvent(() => {
    if (!document.hidden && Date.now() < deadline) reload();
  });
  useEffect(() => {
    if (!pending || expired || busy) return;
    const timer = setInterval(refresh, 5000);
    document.addEventListener("visibilitychange", refresh);
    return () => {
      clearInterval(timer);
      document.removeEventListener("visibilitychange", refresh);
    };
  }, [pending, expired, busy]);

  if (!pending) return null;
  return (
    <section
      ref={panel}
      className="payos-qr"
      aria-label="Thanh toán bằng payOS"
    >
      <h3>
        {expired
          ? "Mã QR đã hết hạn"
          : showQr
            ? "Quét mã QR để thanh toán"
            : "Đang chờ payOS xác nhận"}
      </h3>
      <strong className="payos-amount">{money(fee.amount)}</strong>
      <span>Mã đơn #{fee.orderCode}</span>
      {showQr && (
        <>
          <QRCodeSVG
            role="img"
            aria-label={"Mã QR payOS cho đơn " + fee.orderCode}
            value={fee.qrCode}
            size={252}
            marginSize={4}
            level="M"
          />
          {fee.qrExpiresAt && (
            <time dateTime={fee.qrExpiresAt}>
              Hạn quét{" "}
              {new Date(deadline).toLocaleString("vi-VN", {
                dateStyle: "short",
                timeStyle: "short",
                timeZone: "Asia/Ho_Chi_Minh",
              })}{" "}
              (giờ Việt Nam)
            </time>
          )}
        </>
      )}
      <p>
        {expired
          ? "Hãy kiểm tra giao dịch để cập nhật trạng thái đơn trước khi thanh toán lại."
          : showQr
            ? "Quét mã bằng ứng dụng ngân hàng và giữ nguyên nội dung chuyển khoản. Trang này sẽ tự cập nhật khi payOS xác nhận."
            : checkout
              ? "Mở trang payOS để xem mã QR. Nếu đã chuyển tiền, hãy kiểm tra giao dịch và đừng chuyển thêm."
              : "Chưa lấy được mã QR. Hãy kiểm tra giao dịch trước khi tiếp tục."}
      </p>
      {!expired && checkout && !busy && (
        <a
          className="button outline full"
          href={checkout}
          target="_blank"
          rel="noopener noreferrer"
        >
          <ExternalLink size={17} /> Mở trang payOS
        </a>
      )}
      <button
        type="button"
        className="button full"
        onClick={onCheck}
        disabled={busy}
      >
        <RefreshCw size={17} /> Kiểm tra giao dịch
      </button>
      {!expired && !showQr && !fee.checkoutUrl && onRetry && (
        <button
          type="button"
          className="button outline full"
          onClick={onRetry}
          disabled={busy}
        >
          Thử lấy lại mã QR
        </button>
      )}
    </section>
  );
}
