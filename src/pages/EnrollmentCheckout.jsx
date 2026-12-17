import { useEffect, useRef, useState } from "react";
import { Link } from "react-router-dom";
import { CheckCircle2, QrCode } from "lucide-react";
import { api, ErrorMessage, money, useApp } from "../lib";
import { PayosQr } from "./PayosQr";
import "./EnrollmentCheckout.css";

export function EnrollmentCheckout({ id, justRegistered, returning }) {
  const { user, refreshCatalog } = useApp();
  const [fee, setFee] = useState(null);
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  const started = useRef(false);
  const latest = useRef(0);
  const path = "/enrollments/" + id + "/checkout";

  async function update(action, orderCode) {
    const version = ++latest.current;
    if (action) setBusy(true);
    setError("");
    try {
      const data = await api(
        path,
        action
          ? {
              method: "POST",
              body: { action, orderCode },
            }
          : {},
      );
      if (version !== latest.current) return;
      setFee(data);
      if (action === "start") refreshCatalog().catch(() => {});
      return data;
    } catch (err) {
      if (version === latest.current) setError(err.message);
    } finally {
      if (version === latest.current) setBusy(false);
    }
  }

  useEffect(() => {
    if (started.current) return;
    started.current = true;
    window.scrollTo(0, 0);
    // Only a successful registration in this page starts checkout automatically.
    // On a redirect, fetch the order code from our server, never from the URL.
    if (justRegistered) update("start");
    else
      update().then((data) => {
        if (
          returning &&
          data?.provider === "payos" &&
          data.status === "pending"
        )
          update("sync", data.orderCode);
      });
  }, []);

  const pending = fee?.provider === "payos" && fee.status === "pending";
  const paid = fee?.status === "paid";
  return (
    <section className="section container enrollment-checkout">
      <div className="form-panel">
        <header>
          {(fee || justRegistered) && (
            <CheckCircle2 aria-hidden="true" size={32} />
          )}
          <h1>
            {justRegistered ? "Đăng ký thành công!" : "Học phí đăng ký #" + id}
          </h1>
        </header>
        {justRegistered && (
          <p>Mã đăng ký #{id}. Trung tâm đã nhận được thông tin của bạn.</p>
        )}
        {fee && (
          <>
            <p>
              <strong>{fee.courseName}</strong> · {fee.className}
            </p>
            {fee.enrollmentStatus === "pending" && (
              <p>
                Lớp đang chờ trung tâm duyệt. Thanh toán và duyệt lớp là hai
                bước riêng.
              </p>
            )}
            {paid && (
              <div className="notice" role="status">
                <strong>Đã thanh toán {money(fee.amount)}</strong>
                {fee.orderCode && <p>Mã đơn #{fee.orderCode}</p>}
              </div>
            )}
            {fee.status === "review" && (
              <p role="status">
                Trung tâm đang đối soát giao dịch. Vui lòng không chuyển thêm
                tiền.
              </p>
            )}
            {fee.status === "cancelled" && (
              <p>Đơn thanh toán đã hủy hoặc hết hạn.</p>
            )}
            {pending && (
              <PayosQr
                fee={fee}
                busy={busy}
                reload={() => update()}
                onCheck={() => update("sync", fee.orderCode)}
                onRetry={() => update("start")}
              />
            )}
            {fee.canPay && (
              <button
                type="button"
                className="button full"
                disabled={busy}
                onClick={() => update("start")}
              >
                <QrCode size={18} /> Xem mã QR · {money(fee.amount)}
              </button>
            )}
            {!fee.canPay &&
              (["unpaid", "cancelled"].includes(fee.status) ||
                (fee.status === "pending" && !pending)) && (
                <p>
                  Chưa thể mở mã QR cho đăng ký này. Hãy liên hệ trung tâm để
                  kiểm tra học phí.
                </p>
              )}
          </>
        )}
        {!error && (!fee || busy) && (
          <p role="status">
            {fee
              ? "Đang cập nhật giao dịch…"
              : "Đang tải thông tin thanh toán…"}
          </p>
        )}
        <ErrorMessage>{error}</ErrorMessage>
        {error && (
          <button
            type="button"
            className="button outline full"
            onClick={() => update()}
            disabled={busy}
          >
            Kiểm tra lại đơn đã lưu
          </button>
        )}
        {!user && fee && (
          <p className="muted">
            Nếu đăng ký với tư cách khách, bạn có thể mở lại trang này trên cùng
            trình duyệt trong một giờ kể từ khi đăng ký.
          </p>
        )}
        <footer>
          {user ? (
            <Link
              className="text-link"
              to={
                user.role === "admin"
                  ? "/admin?tab=payments"
                  : "/hoc-vien?tab=payments&enrollment=" + id
              }
            >
              {user.role === "admin" ? "Quản lý học phí" : "Học phí của tôi"}
            </Link>
          ) : (
            <Link
              className="text-link"
              to={
                "/dang-nhap?next=" +
                encodeURIComponent("/dang-ky?checkout=" + id)
              }
            >
              Đăng nhập
            </Link>
          )}
          <Link className="text-link" to="/lien-he">
            Liên hệ hỗ trợ
          </Link>
        </footer>
      </div>
    </section>
  );
}
