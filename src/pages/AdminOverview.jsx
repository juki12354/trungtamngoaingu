import { useState } from "react";
import {
  ArrowRight,
  BarChart3,
  BookOpen,
  CalendarDays,
  CheckCircle2,
  ClipboardList,
  Mail,
  Users,
} from "lucide-react";
import { useLoad, Loading, ErrorMessage, Empty, statusText } from "../lib";

const number = (value) => Number(value || 0).toLocaleString("vi-VN");
const createdDate = (value) => {
  // SQLite timestamps have no suffix but are stored in UTC.
  const timestamp = value.replace(" ", "T");
  const utc = /(?:Z|[+-]\d{2}:?\d{2})$/i.test(timestamp)
    ? timestamp
    : `${timestamp}Z`;
  return new Date(utc).toLocaleDateString("vi-VN", {
    timeZone: "Asia/Ho_Chi_Minh",
  });
};
const statuses = [
  ["confirmed", "Đã xác nhận", "var(--au-green, #3ac47d)"],
  ["pending", "Chờ xác nhận", "var(--au-amber, #f7b924)"],
  ["cancelled", "Đã hủy", "var(--au-red, #d92550)"],
];

function Retry({ error, onRetry }) {
  return (
    <div className="au-load-error">
      <ErrorMessage>{error}</ErrorMessage>
      <button type="button" className="button small" onClick={onRetry}>
        Thử lại
      </button>
    </div>
  );
}

function RegistrationChart({ monthly, metric, year }) {
  const values = monthly.map((month) => Number(month[metric] || 0));
  const total = values.reduce((sum, value) => sum + value, 0);
  const maximum = Math.max(...values);
  const step = Math.max(1, Math.ceil(maximum / 4));
  const ceiling = step * 4;
  const metricLabel =
    metric === "confirmed" ? "đăng ký đã xác nhận" : "đăng ký";
  return (
    <figure className="au-chart">
      <div className="au-chart-metric">
        <strong>{number(total)}</strong>
        <span>
          {metricLabel} trong năm {year}
        </span>
      </div>
      <div
        className="au-chart-plot"
        role="img"
        aria-label={`Biểu đồ ${metricLabel} theo tháng năm ${year}`}
        aria-describedby="au-monthly-description"
      >
        <div className="au-chart-y-axis" aria-hidden="true">
          {[4, 3, 2, 1, 0].map((tick) => (
            <span key={tick}>{number(tick * step)}</span>
          ))}
        </div>
        <div className="au-chart-bars" aria-hidden="true">
          {monthly.map((month, index) => {
            const value = values[index];
            return (
              <div
                className="au-chart-column"
                key={month.month}
                title={`Tháng ${index + 1}: ${number(value)} ${metricLabel}`}
              >
                <div className="au-chart-bar-track">
                  <span
                    className="au-chart-bar"
                    style={{ height: `${(value / ceiling) * 100}%` }}
                  >
                    {value > 0 && (
                      <span className="au-chart-bar-value">
                        {number(value)}
                      </span>
                    )}
                  </span>
                </div>
                <span className="au-chart-month">{index + 1}</span>
              </div>
            );
          })}
        </div>
      </div>
      <figcaption className="au-chart-caption" id="au-monthly-description">
        {total === 0
          ? `Chưa có ${metricLabel} trong năm ${year}.`
          : `Số ${metricLabel} được tạo từ tháng 1 đến tháng 12 năm ${year}.`}
        <span className="sr-only">
          {monthly
            .map(
              (month, index) =>
                ` Tháng ${index + 1}: ${number(values[index])}.`,
            )
            .join("")}
        </span>
      </figcaption>
    </figure>
  );
}

function RegistrationStatus({ monthly, year }) {
  const totals = Object.fromEntries(
    statuses.map(([key]) => [
      key,
      monthly.reduce((sum, month) => sum + Number(month[key] || 0), 0),
    ]),
  );
  const total = Object.values(totals).reduce((sum, value) => sum + value, 0);
  let offset = 0;
  return (
    <>
      <div
        className="au-status-ring"
        role="img"
        aria-label={`Trạng thái đăng ký năm ${year}: ${statuses.map(([key, label]) => `${label} ${number(totals[key])}`).join(", ")}`}
      >
        <svg viewBox="0 0 160 160" aria-hidden="true">
          <circle
            cx="80"
            cy="80"
            r="61"
            fill="none"
            stroke="var(--au-line, #e9edf2)"
            strokeWidth="15"
          />
          {total > 0 &&
            statuses.map(([key, , color]) => {
              const percent = (totals[key] / total) * 100;
              const start = offset;
              offset += percent;
              return (
                <circle
                  key={key}
                  cx="80"
                  cy="80"
                  r="61"
                  fill="none"
                  stroke={color}
                  strokeWidth="15"
                  pathLength="100"
                  strokeDasharray={`${percent} ${100 - percent}`}
                  strokeDashoffset={-start}
                  transform="rotate(-90 80 80)"
                />
              );
            })}
        </svg>
        <div className="au-ring-center">
          <strong>{number(total)}</strong>
          <span>đăng ký</span>
        </div>
      </div>
      <ul className="au-status-legend">
        {statuses.map(([key, label]) => (
          <li key={key}>
            <span>
              <i
                className="au-status-dot"
                data-status={key}
                aria-hidden="true"
              />
              {label}
            </span>
            <strong>{number(totals[key])}</strong>
          </li>
        ))}
      </ul>
      {total === 0 && (
        <p className="au-chart-caption">Chưa có đăng ký trong năm {year}.</p>
      )}
    </>
  );
}

function Statistics() {
  const currentYear = new Date().getFullYear();
  const [year, setYear] = useState(currentYear);
  const [metric, setMetric] = useState("total");
  const from = `${year}-01-01`;
  const to = `${year}-12-31`;
  const { data, error, reload } = useLoad(
    `/admin/reports?from=${from}&to=${to}`,
  );
  const ready = data?.from === from && data?.to === to;
  const monthly = Array.from({ length: 12 }, (_, index) => {
    const month = `${year}-${String(index + 1).padStart(2, "0")}`;
    return (
      data?.monthly?.find((row) => row.month === month) || {
        month,
        total: 0,
        confirmed: 0,
        pending: 0,
        cancelled: 0,
      }
    );
  });
  return (
    <div className="au-dashboard-grid">
      <section
        className="admin-panel au-chart-card"
        aria-labelledby="au-chart-title"
      >
        <div className="au-chart-header">
          <div>
            <h2 id="au-chart-title">Thống kê đăng ký</h2>
            <p>Theo dõi lượng đăng ký khóa học theo tháng</p>
          </div>
          <label className="au-year-select">
            Năm thống kê
            <select
              value={year}
              onChange={(event) => setYear(Number(event.target.value))}
            >
              {[currentYear, currentYear - 1, currentYear - 2].map((value) => (
                <option key={value} value={value}>
                  {value}
                </option>
              ))}
            </select>
          </label>
        </div>
        <div className="au-chart-tabs" aria-label="Loại số liệu đăng ký">
          <button
            type="button"
            aria-pressed={metric === "total"}
            onClick={() => setMetric("total")}
          >
            Tất cả đăng ký
          </button>
          <button
            type="button"
            aria-pressed={metric === "confirmed"}
            onClick={() => setMetric("confirmed")}
          >
            Đã xác nhận
          </button>
        </div>
        {error ? (
          <Retry error={error} onRetry={reload} />
        ) : ready ? (
          <RegistrationChart monthly={monthly} metric={metric} year={year} />
        ) : (
          <Loading />
        )}
      </section>
      <section
        className="admin-panel au-status-card"
        aria-labelledby="au-status-title"
      >
        <div className="au-panel-heading">
          <div>
            <h2 id="au-status-title">Trạng thái đăng ký</h2>
            <p>Phân bổ trong năm {year}</p>
          </div>
          <CheckCircle2 size={20} aria-hidden="true" />
        </div>
        {error ? (
          <p className="au-chart-caption">
            Chưa tải được thống kê trạng thái. Hãy thử tải lại biểu đồ.
          </p>
        ) : ready ? (
          <RegistrationStatus monthly={monthly} year={year} />
        ) : (
          <Loading />
        )}
      </section>
    </div>
  );
}

function RecentEnrollments({ enrollments, onNavigate }) {
  return (
    <section
      className="admin-panel au-recent-panel"
      aria-labelledby="au-recent-title"
    >
      <div className="au-panel-heading">
        <div>
          <h2 id="au-recent-title">Đăng ký gần đây</h2>
          <p>Các đăng ký mới nhất của trung tâm</p>
        </div>
        <button
          type="button"
          className="text-button"
          onClick={() => onNavigate("enrollments")}
        >
          Xem tất cả <ArrowRight size={15} aria-hidden="true" />
        </button>
      </div>
      {enrollments.length ? (
        <div
          className="table-wrap"
          role="region"
          aria-label="Bảng đăng ký gần đây"
          tabIndex={0}
        >
          <table className="au-recent-table">
            <thead>
              <tr>
                <th scope="col">Học viên</th>
                <th scope="col">Email</th>
                <th scope="col">Ngày đăng ký</th>
                <th scope="col">Trạng thái</th>
              </tr>
            </thead>
            <tbody>
              {enrollments.map((enrollment) => (
                <tr key={enrollment.id}>
                  <td>
                    <strong>{enrollment.name}</strong>
                    <small>Đăng ký #{enrollment.id}</small>
                  </td>
                  <td>{enrollment.email}</td>
                  <td>
                    <time dateTime={enrollment.createdAt}>
                      {createdDate(enrollment.createdAt)}
                    </time>
                  </td>
                  <td>
                    <span className={`badge ${enrollment.status}`}>
                      {statusText[enrollment.status] || enrollment.status}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      ) : (
        <Empty>Chưa có đăng ký nào.</Empty>
      )}
    </section>
  );
}

function RecentContacts({ contacts, onNavigate }) {
  return (
    <section
      className="admin-panel au-recent-panel"
      aria-labelledby="au-contacts-title"
    >
      <div className="au-panel-heading">
        <div>
          <h2 id="au-contacts-title">Yêu cầu tư vấn</h2>
          <p>{number(contacts.length)} lời nhắn từ khách hàng</p>
        </div>
        <Mail size={20} aria-hidden="true" />
      </div>
      {contacts.length ? (
        <ul className="au-contact-list">
          {contacts.slice(0, 4).map((contact) => (
            <li className="au-contact-item" key={contact.id}>
              <span className="au-contact-avatar" aria-hidden="true">
                {contact.name
                  .trim()
                  .split(/\s+/)
                  .map((part) => part[0])
                  .slice(-2)
                  .join("")}
              </span>
              <div className="au-contact-content">
                <strong>{contact.name}</strong>
                <span>{contact.email || contact.phone}</span>
                <p>{contact.message}</p>
                <small>{createdDate(contact.createdAt)}</small>
              </div>
            </li>
          ))}
        </ul>
      ) : (
        <Empty>Chưa có lời nhắn tư vấn.</Empty>
      )}
      <button
        type="button"
        className="text-button"
        onClick={() => onNavigate("contacts")}
      >
        Quản lý tư vấn <ArrowRight size={15} aria-hidden="true" />
      </button>
    </section>
  );
}

export default function Overview({ onNavigate }) {
  const { data, error, reload } = useLoad("/admin/overview");
  if (error) return <Retry error={error} onRetry={reload} />;
  if (!data) return <Loading />;
  const stats = [
    ["students", "Học viên", "Tổng học viên trong hệ thống", "blue", Users],
    ["courses", "Khóa học", "Chương trình đang quản lý", "green", BookOpen],
    ["classes", "Lớp học", "Tổng số lớp của trung tâm", "amber", CalendarDays],
    [
      "pending",
      "Chờ xác nhận",
      "Đăng ký cần được xét duyệt",
      "purple",
      ClipboardList,
    ],
  ];
  return (
    <>
      <div className="au-stats">
        {stats.map(([key, label, note, tone, Icon]) => (
          <button
            type="button"
            key={key}
            className="au-stat-card"
            data-tone={tone}
            aria-label={`Xem ${label.toLowerCase()}: ${number(data[key])}`}
            onClick={() => onNavigate(key === "pending" ? "enrollments" : key)}
          >
            <span className="au-stat-icon">
              <Icon size={25} aria-hidden="true" />
            </span>
            <span>
              <span className="au-stat-label">{label}</span>
              <strong className="au-stat-value">{number(data[key])}</strong>
              <span className="au-stat-note">{note}</span>
            </span>
            <ArrowRight
              className="au-stat-arrow"
              size={16}
              aria-hidden="true"
            />
          </button>
        ))}
      </div>
      <Statistics />
      <div className="au-dashboard-bottom">
        <RecentEnrollments
          enrollments={data.enrollments}
          onNavigate={onNavigate}
        />
        <RecentContacts contacts={data.contacts} onNavigate={onNavigate} />
      </div>
      <section
        className="admin-panel au-overview-actions"
        aria-labelledby="au-actions-title"
      >
        <div className="au-panel-heading">
          <div>
            <h2 id="au-actions-title">Thao tác nhanh</h2>
            <p>Truy cập các công việc quản lý thường dùng</p>
          </div>
        </div>
        <div className="au-quick-links">
          {[
            ["courses", "Quản lý khóa học", BookOpen],
            ["enrollments", "Duyệt đăng ký", ClipboardList],
            ["reports", "Xem báo cáo", BarChart3],
          ].map(([resource, label, Icon]) => (
            <button
              type="button"
              key={resource}
              onClick={() => onNavigate(resource)}
            >
              <Icon size={19} aria-hidden="true" />
              <span>{label}</span>
              <ArrowRight size={16} aria-hidden="true" />
            </button>
          ))}
        </div>
      </section>
    </>
  );
}
