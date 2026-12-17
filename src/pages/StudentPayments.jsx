import { useEffect, useRef, useState } from "react";
import { Link } from "react-router-dom";
import {
  ArrowLeft,
  CheckCircle2,
  Copy,
  Landmark,
  Printer,
  QrCode,
  RefreshCw,
  Wallet,
} from "lucide-react";
import { api, Empty, ErrorMessage, Loading, money, useLoad } from "../lib";
import { paymentLabels, providerLabels } from "./paymentLabels";
import { PayosQr, payosCheckoutUrl } from "./PayosQr";
import "./StudentPayments.css";

const formatTime = (iso) =>
  new Date(iso).toLocaleString("vi-VN", {
    dateStyle: "short",
    timeStyle: "short",
    timeZone: "Asia/Ho_Chi_Minh",
  });
const payosEnabled = (mode) => mode === "payos" || mode === "both";

function Status({ fee }) {
  return (
    <span className={"tuition-status " + fee.status} role="status">
      {fee.status === "pending" && fee.provider === "manual" && fee.reportedAt
        ? "Đang chờ trung tâm xác nhận"
        : paymentLabels[fee.status]}
      {fee.isDemo && " · Mô phỏng"}
    </span>
  );
}

function PaymentList({ payments, mode, onSelect, pendingCount, refresh }) {
  return (
    <>
      <div className="tuition-heading">
        <h2>Học phí theo lớp</h2>
        {refresh && (
          <button className="text-link text-button" onClick={refresh}>
            <RefreshCw size={16} /> Làm mới học phí
          </button>
        )}
      </div>
      {pendingCount > 0 && (
        <p className="tuition-note" role="status">
          Bạn có {pendingCount} đăng ký đang chờ duyệt.{" "}
          {payosEnabled(mode) ? (
            "Bạn có thể đóng học phí trước cho lớp đã mở thanh toán. Trung tâm vẫn cần duyệt đăng ký của bạn."
          ) : (
            <>
              Chọn <strong>Làm mới học phí</strong> sau khi trung tâm xác nhận
              lớp.
            </>
          )}
        </p>
      )}
      {!payments.length && !pendingCount && (
        <Empty>
          Chưa có lớp đã duyệt trong tài khoản này.{" "}
          <Link className="text-link" to="/lich-khai-giang">
            Chọn lớp học
          </Link>
          <br />
          Nếu bạn đã đăng ký khi chưa đăng nhập, hãy{" "}
          <Link className="text-link" to="/lien-he">
            liên hệ trung tâm
          </Link>{" "}
          và cung cấp mã đăng ký để liên kết lớp với tài khoản.
        </Empty>
      )}
      {payments.map((fee) => (
        <article className="tuition-row" key={fee.enrollmentId}>
          <div>
            <h3>{fee.courseName}</h3>
            <p>
              {fee.className} · Đăng ký #{fee.enrollmentId}
              {fee.enrollmentStatus === "pending" && " · Chờ duyệt lớp"}
            </p>
          </div>
          <strong>{fee.status === "legacy" ? "—" : money(fee.amount)}</strong>
          <Status fee={fee} />
          <button
            className="button small outline"
            onClick={() => onSelect(fee.enrollmentId)}
          >
            {fee.status === "paid"
              ? "Xem biên nhận"
              : fee.provider === "payos" &&
                  fee.status === "pending" &&
                  fee.qrCode
                ? "Xem mã QR"
                : fee.canPay && payosEnabled(mode)
                  ? "Xem và thanh toán"
                  : "Xem học phí"}
          </button>
        </article>
      ))}
    </>
  );
}

function Detail({ label, value, copy = false }) {
  const [message, setMessage] = useState("");
  async function copyValue() {
    try {
      await navigator.clipboard.writeText(String(value));
      setMessage("Đã sao chép");
    } catch {
      setMessage("Hãy chọn nội dung và sao chép thủ công.");
    }
  }
  return (
    <div>
      <dt>{label}</dt>
      <dd>
        {value}
        {copy && (
          <button
            onClick={copyValue}
            aria-label={"Sao chép " + label.toLowerCase()}
          >
            <Copy size={15} />
          </button>
        )}
        {message && <small role="status">{message}</small>}
      </dd>
    </div>
  );
}

function PaymentSheet({ fee }) {
  const paid = fee.status === "paid";
  return (
    <section className="tuition-sheet">
      <div className="eyebrow">VINH LANGUAGES</div>
      <h2>{paid ? "Biên nhận học phí" : "Thông tin học phí"}</h2>
      <Status fee={fee} />
      {fee.enrollmentStatus === "pending" && (
        <p className="tuition-note">
          Đăng ký lớp đang chờ duyệt. Sau khi thanh toán, bạn vẫn cần chờ trung
          tâm xác nhận lớp.
        </p>
      )}
      <dl>
        <Detail label="Học viên" value={fee.studentName} />
        <Detail label="Khóa học" value={fee.courseName} />
        <Detail label="Lớp" value={fee.className} />
        <Detail label="Mã đăng ký" value={"#" + fee.enrollmentId} />
        {fee.orderCode && <Detail label="Mã đơn" value={fee.orderCode} />}
        {fee.provider && (
          <Detail label="Hình thức" value={providerLabels[fee.provider]} />
        )}
        {fee.paidAt && (
          <Detail label="Ghi nhận lúc" value={formatTime(fee.paidAt)} />
        )}
        {fee.reference && <Detail label="Mã giao dịch" value={fee.reference} />}
      </dl>
      {fee.status !== "legacy" && (
        <div className="tuition-total">
          <span>{paid ? "Số tiền đã ghi nhận" : "Học phí"}</span>
          <strong>{money(fee.amount)}</strong>
        </div>
      )}
      {paid && (
        <p>
          {fee.isDemo
            ? "Biên nhận mô phỏng. Không có giá trị xác nhận thanh toán thực tế."
            : "Biên nhận này không thay thế hóa đơn."}
        </p>
      )}
    </section>
  );
}

function BankTransfer({ fee, submit, reload }) {
  function cancel() {
    if (
      window.confirm("Bạn xác nhận chưa chuyển tiền và muốn hủy yêu cầu này?")
    )
      submit("/cancel");
  }
  return (
    <>
      {fee.reportedAt ? (
        <>
          <h3>Đã gửi thông báo chuyển khoản</h3>
          <p>
            Bạn đã báo chuyển khoản lúc {formatTime(fee.reportedAt)}. Vui lòng
            chờ trung tâm đối chiếu và không chuyển thêm tiền.
          </p>
        </>
      ) : (
        <>
          <h3>Chuyển khoản ngân hàng</h3>
          {fee.isDemo ? (
            <p>
              Bấm “Đã chuyển khoản” để thử bước báo cho trung tâm kiểm tra.
              Không chuyển tiền thật.
            </p>
          ) : (
            fee.bank && (
              <p>
                Kiểm tra tên người nhận, chuyển đúng số tiền và giữ nguyên nội
                dung để trung tâm đối chiếu.
              </p>
            )
          )}
          {fee.bank && !fee.isDemo && (
            <dl>
              <Detail label="Ngân hàng" value={fee.bank.name} />
              <Detail label="Số tài khoản" value={fee.bank.account} copy />
              <Detail label="Chủ tài khoản" value={fee.bank.owner} />
            </dl>
          )}
          {fee.isDemo && (
            <p>
              <strong>Tài khoản mô phỏng của trung tâm</strong>
            </p>
          )}
          {!fee.isDemo && !fee.bank && (
            <p>
              Chưa có thông tin tài khoản nhận tiền. Vui lòng liên hệ trung tâm.
            </p>
          )}
          <dl>
            <Detail label="Số tiền (VND)" value={fee.amount} copy />
            <Detail label="Nội dung" value={fee.transferNote} copy />
          </dl>
          <button className="button full" onClick={() => submit("/report")}>
            Đã chuyển khoản
          </button>
          <button className="button outline full" onClick={cancel}>
            Hủy yêu cầu
          </button>
        </>
      )}
      <button className="button outline full" onClick={reload}>
        <RefreshCw size={17} /> Làm mới
      </button>
    </>
  );
}

function Checkout({ fee, mode, submit, reload, busy }) {
  const start = (provider) =>
    submit("", { provider, enrollmentId: fee.enrollmentId });
  const allowTransfer =
    fee.enrollmentStatus !== "pending" &&
    ["demo", "manual", "both"].includes(mode);
  if (fee.status === "paid")
    return (
      <>
        <CheckCircle2 size={34} color="var(--green)" />
        <h3>{fee.isDemo ? "Mô phỏng thành công" : "Đã ghi nhận học phí"}</h3>
        <p>Bạn có thể in hoặc lưu biên nhận dưới dạng PDF từ hộp thoại in.</p>
        <button className="button full" onClick={() => window.print()}>
          <Printer size={18} /> In biên nhận
        </button>
      </>
    );
  if (fee.status === "free")
    return <p>Lớp này miễn học phí. Bạn không cần thanh toán.</p>;
  if (fee.status === "legacy")
    return (
      <p>
        Đăng ký này có trước khi trung tâm mở thanh toán trực tuyến. Vui lòng
        liên hệ trung tâm để kiểm tra học phí.
      </p>
    );
  if (fee.status === "review")
    return (
      <>
        <h3>Đang đối chiếu giao dịch</h3>
        <p>
          Vui lòng không chuyển thêm tiền. Liên hệ trung tâm và cung cấp mã đơn
          nếu bạn cần hỗ trợ.
        </p>
        {fee.provider === "payos" && payosEnabled(mode) ? (
          <button className="button full" onClick={() => submit("/sync")}>
            <RefreshCw size={17} /> Kiểm tra giao dịch
          </button>
        ) : (
          <button className="button small outline" onClick={reload}>
            Làm mới
          </button>
        )}
      </>
    );
  if (fee.status === "pending") {
    if (fee.provider === "manual")
      return <BankTransfer fee={fee} submit={submit} reload={reload} />;
    if (fee.provider === "demo" && mode === "demo")
      return (
        <>
          <h3>Thử thanh toán</h3>
          <p>Chọn kết quả để xem trạng thái đơn cập nhật trên hệ thống.</p>
          <button
            className="button full"
            onClick={() => submit("/demo", { result: "paid" })}
          >
            Mô phỏng thành công
          </button>
          <button
            className="button full outline"
            onClick={() => submit("/demo", { result: "cancelled" })}
          >
            Mô phỏng hủy
          </button>
        </>
      );
    if (fee.provider === "payos" && payosEnabled(mode))
      return (
        <PayosQr
          fee={fee}
          reload={reload}
          onCheck={() => submit("/sync")}
          onRetry={() => start("payos")}
          busy={busy}
        />
      );
  }
  if (!fee.canPay || mode === "off")
    return (
      <p>
        Hiện chưa thể thanh toán trực tuyến cho lớp này. Vui lòng liên hệ trung
        tâm.
      </p>
    );
  return (
    <>
      {fee.status === "cancelled" && <p>Đơn trước đã hủy. {fee.reason}</p>}
      <h3>Chọn cách thanh toán</h3>
      <p>Kiểm tra lớp học và số tiền trước khi tiếp tục.</p>
      {mode === "demo" && (
        <button className="button full" onClick={() => start("demo")}>
          <Wallet size={19} /> Thanh toán thử
        </button>
      )}
      {payosEnabled(mode) && (
        <button className="button full" onClick={() => start("payos")}>
          <QrCode size={19} /> Thanh toán qua payOS
        </button>
      )}
      {allowTransfer && (
        <button className="button outline full" onClick={() => start("manual")}>
          <Landmark size={19} /> Chuyển khoản ngân hàng
        </button>
      )}
      {payosEnabled(mode) && <p>Chọn payOS để xem mã QR thanh toán.</p>}
      {allowTransfer && mode !== "demo" && (
        <p>
          Với chuyển khoản trực tiếp, trung tâm kiểm tra sau khi bạn báo đã
          chuyển tiền.
        </p>
      )}
    </>
  );
}

function History({ history }) {
  if (!history.length) return null;
  return (
    <details className="tuition-history">
      <summary>Lịch sử giao dịch ({history.length})</summary>
      {history.map((item) => (
        <div className="tuition-row" key={item.orderCode}>
          <div>
            <strong>
              #{item.orderCode} · {providerLabels[item.provider]}
            </strong>
            <p>{formatTime(item.createdAt)}</p>
            {item.reason && <p>{item.reason}</p>}
            {item.reference && <p>Mã giao dịch {item.reference}</p>}
          </div>
          <strong>{money(item.amount)}</strong>
          <Status fee={item} />
        </div>
      ))}
    </details>
  );
}

export function StudentPayments({
  enrollmentId,
  onSelect,
  pendingCount,
  onRefresh,
  request = api,
}) {
  const { data, error, reload } = useLoad("/payments", request);
  const [issue, setIssue] = useState("");
  const [busy, setBusy] = useState(false);
  const container = useRef(null);
  const synced = useRef(null);
  const fee = data?.payments.find((row) => row.enrollmentId === enrollmentId);

  async function submit(path, body) {
    setBusy(true);
    setIssue("");
    try {
      const order = await request(
        path ? "/payments/" + fee.orderCode + path : "/payments",
        {
          method: "POST",
          body,
        },
      );
      // A previous return URL can still have gateway parameters after retry.
      if (body?.provider === "payos" && order.qrCode)
        synced.current = order.orderCode;
      if (
        container.current &&
        body?.provider === "payos" &&
        order.status === "pending" &&
        !order.qrCode &&
        !order.qrExpiresAt
      ) {
        const url = payosCheckoutUrl(order.checkoutUrl);
        if (!url) throw new Error("Liên kết payOS không hợp lệ.");
        window.location.assign(url);
        return;
      }
    } catch (err) {
      setIssue(err.message);
    }
    if (container.current) reload();
  }

  useEffect(() => {
    // Restore server state if the browser brings this page back from its cache.
    function onPageShow(event) {
      if (!event.persisted) return;
      synced.current = null;
      reload();
    }
    window.addEventListener("pageshow", onPageShow);
    const top = container.current.getBoundingClientRect().top;
    if (request === api && (top < 80 || top > window.innerHeight * 0.5))
      container.current.scrollIntoView({ block: "start" });
    return () => window.removeEventListener("pageshow", onPageShow);
  }, []);
  useEffect(() => {
    setBusy(false);
    // Reconcile once on return. Never trust gateway query strings for payment state.
    if (
      fee?.provider === "payos" &&
      fee.status === "pending" &&
      (!fee.qrCode ||
        new URLSearchParams(window.location.search).has("status")) &&
      payosEnabled(data.mode) &&
      synced.current !== fee.orderCode
    ) {
      synced.current = fee.orderCode;
      submit("/sync");
    }
  }, [data, error]);

  return (
    <div className="tuition" ref={container}>
      {enrollmentId && (
        <button className="text-button text-link" onClick={() => onSelect()}>
          <ArrowLeft size={16} /> Tất cả học phí
        </button>
      )}
      <ErrorMessage>{error || issue}</ErrorMessage>
      {error ? (
        <button className="button small outline" onClick={reload}>
          Thử lại
        </button>
      ) : !data ? (
        <Loading />
      ) : (
        <>
          {data.mode === "off" && (
            <p className="tuition-demo">
              Trung tâm chưa mở thu tiền trực tuyến.{" "}
              <Link className="text-link" to="/thu-thanh-toan">
                Thử thanh toán với lớp mẫu
              </Link>
            </p>
          )}
          {data.mode === "demo" && (
            <p className="tuition-demo">
              <strong>Chế độ mô phỏng.</strong> Bạn có thể thử thanh toán mà
              không chuyển tiền thật.
            </p>
          )}
          {!enrollmentId ? (
            <PaymentList
              payments={data.payments}
              mode={data.mode}
              onSelect={onSelect}
              pendingCount={pendingCount}
              refresh={
                onRefresh &&
                (() => {
                  reload();
                  onRefresh();
                })
              }
            />
          ) : !fee ? (
            <Empty>
              Chưa có học phí cho đăng ký này trong tài khoản của bạn.
            </Empty>
          ) : (
            <>
              <div className="tuition-layout">
                <PaymentSheet fee={fee} />
                <div>
                  <fieldset
                    disabled={busy}
                    className="tuition-actions"
                    aria-label="Thanh toán học phí"
                  >
                    <Checkout
                      fee={fee}
                      mode={data.mode}
                      submit={submit}
                      reload={reload}
                      busy={busy}
                    />
                    {busy && <p role="status">Đang cập nhật giao dịch…</p>}
                  </fieldset>
                  <History history={fee.history} />
                  <Link className="text-link" to="/lien-he">
                    Liên hệ trung tâm
                  </Link>
                </div>
              </div>
            </>
          )}
        </>
      )}
    </div>
  );
}
