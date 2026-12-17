import { useState } from "react";
import { Link } from "react-router-dom";
import { GraduationCap, ShieldCheck, RotateCcw } from "lucide-react";
import { StudentPayments } from "./StudentPayments";
import AdminPayments from "./AdminPayments";
import { createTrialRequest } from "./paymentTrialData";
import "./PaymentTrial.css";

export default function PaymentTrial() {
  const [version, restart] = useState(0);
  return <TrialSession key={version} reset={() => restart((v) => v + 1)} />;
}

function TrialSession({ reset }) {
  const [request] = useState(createTrialRequest);
  const [admin, setAdmin] = useState(false);
  const [selected, select] = useState(null);
  function change(fn) {
    fn();
    window.scrollTo(0, 0);
  }
  return (
    <section className="container section payment-trial">
      <div className="trial-heading">
        <div>
          <span className="eyebrow">BẢN DÙNG THỬ</span>
          <h1>Thanh toán học phí</h1>
        </div>
        <button className="button small outline" onClick={() => change(reset)}>
          <RotateCcw size={16} /> Làm lại
        </button>
      </div>
      <p className="trial-guide">
        Trang này chỉ mô phỏng giao dịch.{" "}
        <Link className="text-link" to="/hoc-vien?tab=payments">
          Mở trang học phí của tôi
        </Link>
      </p>
      <div
        className="portal-tabs"
        role="group"
        aria-label="Chọn vai trò mô phỏng"
      >
        <button
          aria-pressed={!admin}
          className={!admin ? "active" : ""}
          onClick={() => change(() => setAdmin(false))}
        >
          <GraduationCap size={20} /> Học viên
        </button>
        <button
          aria-pressed={admin}
          className={admin ? "active" : ""}
          onClick={() => change(() => setAdmin(true))}
        >
          <ShieldCheck size={19} /> Admin
        </button>
      </div>
      {admin ? (
        <>
          <p className="trial-guide">
            Chọn <strong>Đối chiếu</strong> cho đơn chuyển khoản. Dùng mã giả
            như <strong>THU-001</strong>, nhập đúng số tiền và xác nhận. Sau đó
            quay lại vai Học viên để xem biên nhận.
          </p>
          <div className="admin-shell trial-admin">
            <div className="admin-body">
              <AdminPayments request={request} />
            </div>
          </div>
        </>
      ) : (
        <>
          <p className="trial-guide">
            Chọn một lớp mẫu để thử thanh toán tự động hoặc chuyển khoản. Với
            chuyển khoản, bấm <strong>Đã chuyển khoản</strong> rồi chuyển sang
            vai <strong>Admin</strong> để duyệt.
          </p>
          <StudentPayments
            key={selected}
            enrollmentId={selected}
            onSelect={(id) => change(() => select(id))}
            request={request}
          />
        </>
      )}
      <p className="trial-footnote">
        Mọi thao tác chỉ dùng dữ liệu mẫu trong trang này. Tải lại trang hoặc
        bấm Làm lại để bắt đầu từ đầu.
      </p>
    </section>
  );
}
