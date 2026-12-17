import { useState } from "react";
import { Link, useSearchParams } from "react-router-dom";
import { ArrowRight } from "lucide-react";
import { EnrollmentCheckout } from "./EnrollmentCheckout";
import {
  useApp,
  api,
  PageHeading,
  Field,
  ErrorMessage,
  Success,
  money,
  date,
  LanguageSelect,
} from "../lib";
const canEnroll = (cls) =>
  cls?.effectiveStatus === "enrolling" && cls.enrolled < cls.capacity;
export function Enrollment() {
  const { catalog, user, refreshCatalog } = useApp();
  const [params, setParams] = useSearchParams();
  const checkoutId = Number(params.get("checkout"));
  const initialClass = catalog.classes.find(
    (c) => c.id === Number(params.get("class")),
  );
  const [courseId, setCourseId] = useState(
    String(
      initialClass?.courseId ||
        params.get("course") ||
        catalog.courses[0]?.id ||
        "",
    ),
  );
  const [classId, setClassId] = useState(
    canEnroll(initialClass) ? String(initialClass.id) : "",
  );
  const [classNotice, setClassNotice] = useState(
    params.has("class") && !canEnroll(initialClass)
      ? "Lớp từ liên kết không còn nhận đăng ký hoặc đã đủ chỗ. Vui lòng chọn lớp khác đang mở."
      : "",
  );
  const [language, setLanguage] = useState(
    catalog.courses.find((c) => c.id === Number(courseId))?.language || "en",
  );
  const [busy, setBusy] = useState(false),
    [error, setError] = useState(""),
    [result, setResult] = useState(null);
  const classes = catalog.classes.filter(
    (c) => c.courseId === Number(courseId) && canEnroll(c),
  );
  const selectedClass = classes.find((c) => c.id === Number(classId));
  const course = catalog.courses.find((c) => c.id === Number(courseId));
  const returnTo = selectedClass
    ? `/dang-ky?class=${selectedClass.id}`
    : course
      ? `/dang-ky?course=${course.id}`
      : "/dang-ky";
  async function submit(e) {
    e.preventDefault();
    if (!selectedClass) {
      setError("Vui lòng chọn lớp đang mở và còn chỗ trước khi gửi đăng ký.");
      return;
    }
    setBusy(true);
    setError("");
    const body = Object.fromEntries(new FormData(e.currentTarget));
    body.classId = Number(classId);
    try {
      const data = await api("/enrollments", { method: "POST", body });
      setResult(data);
      if (data.showCheckout) {
        setParams({ checkout: data.id }, { replace: true });
      } else {
        refreshCatalog().catch(() => {});
      }
    } catch (e) {
      setError(e.message);
      setClassId("");
      await refreshCatalog().catch(() => {});
    } finally {
      setBusy(false);
    }
  }
  if (Number.isSafeInteger(checkoutId) && checkoutId > 0) {
    return (
      <EnrollmentCheckout
        key={checkoutId + "-" + (user?.id ?? "guest")}
        id={checkoutId}
        justRegistered={result?.showCheckout && result.id === checkoutId}
        returning={params.has("status") || params.has("cancel")}
      />
    );
  }
  const qr = catalog.payosEnabled && course?.tuition > 0;
  return (
    <>
      <PageHeading
        eyebrow="ĐĂNG KÝ KHÓA HỌC"
        title="Bước đầu tiên cho hành trình mới."
      >
        Chọn lớp học và để lại thông tin. Vinh English sẽ đồng hành cùng bạn từ
        đây.
      </PageHeading>
      <section className="section container registration-grid">
        <div className="form-panel">
          {result && !result.showCheckout ? (
            <Success
              title="Đăng ký thành công!"
              to={user ? "/hoc-vien" : "/khoa-hoc"}
              link={user ? "Xem đăng ký của tôi" : "Khám phá thêm khóa học"}
            >
              Mã đăng ký #{result.id}. Thông tin đã được lưu và đang chờ trung
              tâm xác nhận. Bạn chưa cần thanh toán.{" "}
              {user
                ? "Khi lớp được duyệt, bạn có thể xem học phí trong cổng học viên."
                : "Trung tâm sẽ hướng dẫn bạn liên kết tài khoản học viên để xem học phí sau khi duyệt lớp."}
            </Success>
          ) : (
            <form onSubmit={submit}>
              <h2>Thông tin của bạn</h2>
              {!user && (
                <p className="form-hint">
                  <Link to={"/dang-nhap?next=" + encodeURIComponent(returnTo)}>
                    Đăng nhập
                  </Link>{" "}
                  để lưu đăng ký và xem lại học phí trong tài khoản. Nếu đăng ký
                  với tư cách khách, bạn cần nhờ trung tâm liên kết tài khoản.
                </p>
              )}
              <div className="form-grid">
                <Field
                  label="Họ và tên *"
                  name="name"
                  autoComplete="name"
                  required
                  maxLength={100}
                  defaultValue={user?.name}
                />
                <Field
                  label="Ngày sinh"
                  name="birthday"
                  type="date"
                  max={new Date().toISOString().slice(0, 10)}
                  defaultValue={user?.birthday}
                />
                <Field
                  label="Số điện thoại *"
                  name="phone"
                  type="tel"
                  autoComplete="tel"
                  placeholder="09xx xxx xxx"
                  pattern="(0|\+84)[0-9]{9,10}"
                  required
                  defaultValue={user?.phone}
                />
                <Field
                  label="Email *"
                  name="email"
                  type="email"
                  autoComplete="email"
                  required
                  defaultValue={user?.email}
                  readOnly={Boolean(user)}
                />
              </div>
              <h3>Chọn lớp phù hợp</h3>
              <LanguageSelect
                label="Ngôn ngữ muốn học"
                all={false}
                value={language}
                onChange={(v) => {
                  setLanguage(v);
                  setCourseId(
                    String(
                      catalog.courses.find((c) => c.language === v)?.id || "",
                    ),
                  );
                  setClassId("");
                  setClassNotice("");
                }}
              />
              <Field label="Khóa học *">
                <select
                  value={courseId}
                  onChange={(e) => {
                    setCourseId(e.target.value);
                    setClassId("");
                    setClassNotice("");
                  }}
                  required
                >
                  <option value="">Chọn khóa học</option>
                  {catalog.courses
                    .filter((c) => c.language === language)
                    .map((c) => (
                      <option key={c.id} value={c.id}>
                        {c.name}
                      </option>
                    ))}
                </select>
              </Field>
              <Field label="Lớp, ca học và cơ sở *">
                <select
                  value={selectedClass ? classId : ""}
                  onChange={(e) => {
                    setClassId(e.target.value);
                    setClassNotice("");
                  }}
                  disabled={busy || !classes.length}
                  required
                >
                  <option value="">Chọn lớp học</option>
                  {classes.map((c) => (
                    <option key={c.id} value={c.id}>
                      {c.name} · {c.schedule} · {c.campus} · Khai giảng{" "}
                      {date(c.startDate)} · Còn {c.capacity - c.enrolled} chỗ
                    </option>
                  ))}
                </select>
              </Field>
              {classNotice && (
                <p className="form-hint" role="status">
                  {classNotice}
                </p>
              )}
              {!classes.length && (
                <p className="muted" role="status">
                  Chưa có lớp còn nhận đăng ký cho khóa này.{" "}
                  <Link to="/lien-he">Liên hệ tư vấn</Link>
                </p>
              )}
              <Field label="Ghi chú">
                <textarea
                  name="note"
                  rows={3}
                  maxLength={2000}
                  placeholder="Mục tiêu học tập hoặc điều bạn muốn chúng tôi biết…"
                />
              </Field>
              {qr && (
                <p className="form-hint">
                  Sau khi gửi, bạn sẽ thấy mã QR payOS cho học phí{" "}
                  {money(course.tuition)}. Chỉ chuyển tiền khi đã kiểm tra đúng
                  lớp và số tiền. Trung tâm sẽ duyệt lớp riêng.
                </p>
              )}
              <label className="check-field">
                <input type="checkbox" required />
                Tôi đồng ý để trung tâm sử dụng thông tin trên để liên hệ về
                đăng ký này.
              </label>
              <ErrorMessage>{error}</ErrorMessage>
              <button className="button full" disabled={busy || !selectedClass}>
                {busy ? "Đang gửi đăng ký…" : "Gửi đăng ký khóa học"}
                <ArrowRight size={18} />
              </button>
            </form>
          )}
        </div>
        <aside className="registration-aside">
          <span className="eyebrow">HÀNH TRÌNH CỦA BẠN</span>
          <h2>
            Một khởi đầu.
            <br />
            Nhiều điều tốt đẹp.
          </h2>
          {course && (
            <div className="selected-course">
              <img src={course.image} alt={course.name} />
              <h3>{course.name}</h3>
              <p>
                {course.duration} tuần · {course.lessons} buổi
              </p>
              <strong>{money(course.tuition)}</strong>
            </div>
          )}
          <ol className="steps">
            <li>
              <span>01</span>
              <div>
                <strong>Chọn lớp, gửi đăng ký</strong>
                <p>Chỉ mất vài phút để bắt đầu.</p>
              </div>
            </li>
            <li>
              <span>02</span>
              <div>
                <strong>
                  {qr ? "Quét mã QR payOS" : "Trung tâm xác nhận"}
                </strong>
                <p>
                  {qr
                    ? "Mở ứng dụng ngân hàng để thanh toán."
                    : "Tư vấn lộ trình và giải đáp thắc mắc."}
                </p>
              </div>
            </li>
            <li>
              <span>03</span>
              <div>
                <strong>Xem học phí và lịch học</strong>
                <p>Đăng nhập cổng học viên sau khi lớp được duyệt.</p>
              </div>
            </li>
          </ol>
          <Link className="text-link" to={`/kiem-tra?language=${language}`}>
            Chưa rõ trình độ? Làm bài test
            <ArrowRight size={16} />
          </Link>
        </aside>
      </section>
    </>
  );
}
