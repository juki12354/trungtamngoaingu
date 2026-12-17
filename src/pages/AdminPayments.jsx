import { useEffect, useRef, useState } from "react";
import {
  Banknote,
  FileSearch,
  FlaskConical,
  RefreshCw,
  Search,
  Wallet,
  X,
} from "lucide-react";
import {
  api,
  Empty,
  ErrorMessage,
  Field,
  Loading,
  money,
  useLoad,
} from "../lib";
import { paymentLabels, providerLabels } from "./paymentLabels";
import "./AdminPayments.css";

const pageSize = 8;
const isDemo = (row) => row.isDemo || row.provider === "demo";
const needsCheck = (row) =>
  row.provider === "manual" && row.status === "pending";
const sum = (rows) => rows.reduce((total, row) => total + row.amount, 0);
const timestamp = (date) =>
  new Date(date).toLocaleString("vi-VN", {
    timeZone: "Asia/Ho_Chi_Minh",
    dateStyle: "short",
    timeStyle: "short",
  });

function normalize(value) {
  return String(value ?? "")
    .toLocaleLowerCase("vi")
    .normalize("NFD")
    .replace(/\p{M}/gu, "")
    .replaceAll("đ", "d")
    .trim();
}

function matches(row, filter, query) {
  if (filter === "manual" ? !needsCheck(row) : filter && row.status !== filter)
    return false;
  if (!query) return true;
  return [
    row.studentName,
    row.email,
    row.courseName,
    row.className,
    `#${row.enrollmentId}`,
    ...row.history.flatMap((p) => [
      `#${p.orderCode}`,
      p.reference,
      p.transferNote,
    ]),
  ].some((value) => normalize(value).includes(query));
}

function Status({ row }) {
  const tone = {
    paid: "confirmed",
    pending: "pending",
    review: "cancelled",
    cancelled: "cancelled",
  }[row.status];
  return (
    <span className="au-payment-status">
      <span className={`badge ${tone || ""}`}>{paymentLabels[row.status]}</span>
      {isDemo(row) && <span className="badge au-simulated">Mô phỏng</span>}
    </span>
  );
}

function PaymentSummary({ rows, simulated }) {
  const paid = rows.filter((r) => r.status === "paid");
  const demo = paid.filter(isDemo);
  const real = paid.filter((r) => !isDemo(r));
  const manual = rows.filter(needsCheck);
  return (
    <section
      className="au-stats au-payment-stats"
      aria-label="Tổng hợp theo bộ lọc"
    >
      {[
        [
          "Thực thu",
          money(sum(real)),
          `${real.length} giao dịch thật`,
          Wallet,
          "green",
        ],
        [
          "Chờ đối chiếu",
          manual.length,
          `${manual.filter((r) => r.reportedAt).length} lượt báo đã chuyển`,
          Banknote,
          "amber",
        ],
        simulated
          ? [
              "Đã thu mô phỏng",
              money(sum(demo)),
              "Không tính vào thực thu",
              FlaskConical,
              "purple",
            ]
          : [
              "Cần đối soát",
              rows.filter((r) => r.status === "review").length,
              "Kiểm tra lại với payOS",
              FileSearch,
              "purple",
            ],
      ].map(([label, value, note, Icon, tone]) => (
        <div key={label} className="au-stat-card" data-tone={tone}>
          <span className="au-stat-icon">
            <Icon aria-hidden="true" />
          </span>
          <div>
            <span className="au-stat-label">{label}</span>
            <strong className="au-stat-value">{value}</strong>
            <span className="au-stat-note">{note}</span>
          </div>
        </div>
      ))}
    </section>
  );
}

function ManualReview({ row, busy, submit }) {
  const [reject, setReject] = useState(false);
  function resolve(event) {
    event.preventDefault();
    const fields = new FormData(event.currentTarget);
    const decision = reject
      ? { result: "cancelled", reason: fields.get("reason").trim() }
      : {
          result: "paid",
          reference: fields.get("reference").trim(),
          amount: Number(fields.get("amount")),
          verified: fields.has("verified"),
        };
    submit(`/admin/payments/${row.orderCode}/resolve`, decision);
  }
  return (
    <form onSubmit={resolve}>
      <div className="form-hint">
        <strong>
          {row.transferNote} · {money(row.amount)}
        </strong>
        <br />
        {isDemo(row)
          ? "Mô phỏng chuyển khoản. Dùng mã giả và nhập đúng học phí để thử duyệt. Không chuyển tiền thật."
          : "Mở sao kê tài khoản trung tâm và đối chiếu số tiền, nội dung chuyển khoản và mã giao dịch. Chỉ xác nhận sau khi tiền đã vào tài khoản."}
      </div>
      <div className="au-payment-choice">
        <label>
          <input
            type="radio"
            name="decision"
            checked={!reject}
            onChange={() => setReject(false)}
          />{" "}
          Đã nhận đủ tiền
        </label>
        <label>
          <input
            type="radio"
            name="decision"
            checked={reject}
            onChange={() => setReject(true)}
          />{" "}
          Từ chối giao dịch
        </label>
      </div>
      {reject ? (
        <Field label="Lý do từ chối">
          <textarea
            name="reason"
            required
            minLength={3}
            maxLength={300}
            placeholder="Nêu rõ lý do để học viên kiểm tra lại."
          />
        </Field>
      ) : (
        <>
          <div className="form-grid">
            <Field
              label="Mã giao dịch ngân hàng"
              name="reference"
              required
              pattern="[A-Za-z0-9._\/\-]{4,64}"
              title="Từ 4 đến 64 ký tự, gồm chữ cái không dấu, số và các dấu . _ / -"
              maxLength={64}
              autoComplete="off"
            />
            <Field
              label="Số tiền thực nhận (VND)"
              name="amount"
              type="number"
              inputMode="numeric"
              min={row.amount}
              max={row.amount}
              required
            />
          </div>
          <label className="au-payment-choice">
            <input type="checkbox" name="verified" required /> Tôi đã đối chiếu
            giao dịch
          </label>
        </>
      )}
      <button className="button" disabled={busy}>
        {busy
          ? "Đang xử lý…"
          : reject
            ? "Xác nhận từ chối"
            : isDemo(row)
              ? "Xác nhận mô phỏng"
              : "Xác nhận đã thu"}
      </button>
    </form>
  );
}

function PaymentDetails({ row, mode, request, onClose, onSaved }) {
  const dialog = useRef(null);
  const [error, setError] = useState("");
  const [busy, setBusy] = useState(false);
  useEffect(() => {
    dialog.current.showModal();
  }, []);
  async function submit(path, body) {
    setBusy(true);
    setError("");
    try {
      await request(path, { method: "POST", body });
      onSaved(
        body
          ? "Đã lưu kết quả đối chiếu."
          : "Đã kiểm tra trạng thái với payOS.",
      );
    } catch (e) {
      setError(e.message);
      setBusy(false);
    }
  }
  return (
    <dialog
      ref={dialog}
      className="edit-dialog au-payment-dialog"
      aria-labelledby="payment-title"
      onCancel={(e) => (busy ? e.preventDefault() : onClose())}
    >
      <div className="dialog-header">
        <h2 id="payment-title">Học phí · Đăng ký #{row.enrollmentId}</h2>
        <button
          className="icon-button"
          aria-label="Đóng"
          disabled={busy}
          onClick={onClose}
        >
          <X size={18} />
        </button>
      </div>
      <div className="au-payment-details">
        <strong>{row.studentName}</strong> · {row.email}
        <p>
          {row.className} · {row.courseName}
        </p>
        <div className="au-payment-line">
          <strong>
            {row.status === "legacy"
              ? "Chưa xác định học phí"
              : money(row.amount)}
          </strong>
          <Status row={row} />
        </div>
        {row.status === "legacy" && (
          <p>
            Đăng ký có trước khi áp dụng thanh toán trực tuyến. Hãy kiểm tra hồ
            sơ thu phí cũ.
          </p>
        )}
        {row.status === "review" && (
          <p>
            Giao dịch cần đối soát. Kiểm tra sao kê và liên hệ bên cung cấp dịch
            vụ trước khi yêu cầu học viên thanh toán lại.
          </p>
        )}
        {row.history.length > 0 && (
          <>
            <h3>Lịch sử giao dịch</h3>
            {row.history.map((p) => (
              <div key={p.orderCode} className="au-payment-attempt">
                <div className="au-payment-line">
                  <strong>
                    {providerLabels[p.provider]} · #{p.orderCode}
                  </strong>
                  <Status row={p} />
                </div>
                <p>
                  {money(p.amount)} · Tạo lúc {timestamp(p.createdAt)}
                </p>
                {p.transferNote && (
                  <p>
                    Nội dung chuyển khoản <strong>{p.transferNote}</strong>
                  </p>
                )}
                {p.reportedAt && (
                  <p>Học viên báo đã chuyển lúc {timestamp(p.reportedAt)}</p>
                )}
                {p.paidAt && <p>Ghi nhận lúc {timestamp(p.paidAt)}</p>}
                {p.reference && (
                  <p>
                    Mã giao dịch <strong>{p.reference}</strong>
                  </p>
                )}
                {p.reason && (
                  <p>
                    {p.status === "cancelled" ? "Lý do hủy" : "Ghi chú"} ·{" "}
                    {p.reason}
                  </p>
                )}
              </div>
            ))}
          </>
        )}
        {row.provider === "payos" &&
          ["both", "payos"].includes(mode) &&
          ["pending", "review"].includes(row.status) && (
            <button
              className="button"
              disabled={busy}
              onClick={() => submit(`/payments/${row.orderCode}/sync`)}
            >
              <RefreshCw size={16} />{" "}
              {busy ? "Đang kiểm tra…" : "Kiểm tra với payOS"}
            </button>
          )}
      </div>
      {needsCheck(row) && (
        <ManualReview row={row} busy={busy} submit={submit} />
      )}
      <ErrorMessage>{error}</ErrorMessage>
    </dialog>
  );
}

export default function AdminPayments({ request = api }) {
  const { data, error, reload } = useLoad("/admin/payments", request);
  const [query, setQuery] = useState("");
  const [filter, setFilter] = useState("");
  const [page, setPage] = useState(1);
  const [detail, setDetail] = useState(null);
  const [notice, setNotice] = useState("");
  if (error)
    return (
      <div className="admin-panel">
        <ErrorMessage>{error}</ErrorMessage>
        <button className="button" onClick={reload}>
          Thử lại
        </button>
      </div>
    );
  if (!data) return <Loading />;
  const term = normalize(query);
  const rows = data.payments.filter((r) => matches(r, filter, term));
  const pages = Math.max(1, Math.ceil(rows.length / pageSize));
  const current = Math.min(page, pages);
  return (
    <>
      <PaymentSummary
        rows={rows}
        simulated={data.mode === "demo" || rows.some(isDemo)}
      />
      <div className="admin-panel au-payments">
        {data.mode === "demo" && (
          <p className="form-hint">
            Chế độ mô phỏng. Dùng thông tin giả khi đối chiếu giao dịch thử.
          </p>
        )}
        {data.mode === "off" && (
          <p className="form-hint">Trung tâm chưa bật thanh toán trực tuyến.</p>
        )}
        <div className="admin-toolbar">
          <label className="search-box">
            <Search size={18} />
            <input
              aria-label="Tìm học phí"
              placeholder="Học viên, lớp, mã giao dịch…"
              value={query}
              onChange={(e) => {
                setQuery(e.target.value);
                setPage(1);
              }}
            />
          </label>
          <label>
            Trạng thái thanh toán
            <select
              aria-label="Trạng thái thanh toán"
              value={filter}
              onChange={(e) => {
                setFilter(e.target.value);
                setPage(1);
              }}
            >
              <option value="">Tất cả trạng thái</option>
              <option value="manual">Chờ đối chiếu chuyển khoản</option>
              {Object.entries(paymentLabels).map(([key, label]) => (
                <option value={key} key={key}>
                  {label}
                </option>
              ))}
            </select>
          </label>
          <button
            className="button outline"
            onClick={() => {
              setNotice("");
              reload();
            }}
          >
            <RefreshCw size={16} /> Làm mới
          </button>
        </div>
        {notice && (
          <p role="status" className="notice">
            {notice}
          </p>
        )}
        {!rows.length ? (
          <Empty>
            {data.payments.length
              ? "Không có kết quả phù hợp."
              : "Chưa có đăng ký lớp được xác nhận."}
          </Empty>
        ) : (
          <>
            <div
              className="table-wrap"
              role="region"
              aria-label="Học phí theo đăng ký lớp"
              tabIndex={0}
            >
              <table>
                <thead>
                  <tr>
                    <th>Học viên</th>
                    <th>Lớp học</th>
                    <th>Học phí</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                  </tr>
                </thead>
                <tbody>
                  {rows
                    .slice((current - 1) * pageSize, current * pageSize)
                    .map((row) => (
                      <tr key={row.enrollmentId}>
                        <td>
                          <strong>{row.studentName}</strong>
                          <small>{row.email}</small>
                        </td>
                        <td>
                          {row.className}
                          <small>{row.courseName}</small>
                        </td>
                        <td>
                          <strong>
                            {row.status === "legacy" ? "—" : money(row.amount)}
                          </strong>
                          {row.provider && (
                            <small>
                              {providerLabels[row.provider]} · #{row.orderCode}
                            </small>
                          )}
                        </td>
                        <td>
                          <Status row={row} />
                          {row.paidAt && <small>{timestamp(row.paidAt)}</small>}
                          {needsCheck(row) && (
                            <small>
                              {row.reportedAt
                                ? "Học viên đã báo chuyển"
                                : "Chờ đối chiếu"}
                            </small>
                          )}
                        </td>
                        <td>
                          <button
                            className="button outline small"
                            aria-label={`Chi tiết học phí #${row.enrollmentId}`}
                            onClick={() => {
                              setNotice("");
                              setDetail(row);
                            }}
                          >
                            {needsCheck(row) ? "Đối chiếu" : "Chi tiết"}
                          </button>
                        </td>
                      </tr>
                    ))}
                </tbody>
              </table>
            </div>
            <div className="pagination">
              <span>
                {rows.length} đăng ký · Trang {current}/{pages}
              </span>
              <div>
                <button
                  disabled={current === 1}
                  onClick={() => setPage(current - 1)}
                >
                  Trước
                </button>
                <button
                  disabled={current === pages}
                  onClick={() => setPage(current + 1)}
                >
                  Sau
                </button>
              </div>
            </div>
          </>
        )}
      </div>
      {detail && (
        <PaymentDetails
          row={detail}
          mode={data.mode}
          request={request}
          onClose={() => setDetail(null)}
          onSaved={(message) => {
            setDetail(null);
            setNotice(message);
            reload();
          }}
        />
      )}
    </>
  );
}
