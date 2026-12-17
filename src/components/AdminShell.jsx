import { useEffect, useRef, useState } from "react";
import { Link } from "react-router-dom";
import {
  ArrowUpRight,
  Bell,
  ChevronDown,
  ChevronRight,
  GraduationCap,
  Home,
  LogOut,
  Menu,
  PanelLeftClose,
  PanelLeftOpen,
  Search,
  ShieldCheck,
} from "lucide-react";
import { useApp } from "../lib";

const groups = [
  ["Bảng điều khiển", ["overview"]],
  [
    "Quản lý đào tạo",
    [
      "courses",
      "classes",
      "students",
      "teachers",
      "enrollments",
      "payments",
      "materials",
    ],
  ],
  ["Nội dung & tư vấn", ["recruitment", "questions", "news", "contacts"]],
  ["Hệ thống", ["reports", "password"]],
];

const descriptions = {
  overview: "Theo dõi hoạt động và những công việc cần xử lý của trung tâm.",
  courses: "Quản lý chương trình, ngôn ngữ, cấp độ và học phí.",
  students: "Thông tin tài khoản và hồ sơ học viên tại trung tâm.",
  teachers: "Quản lý đội ngũ giảng dạy, chuyên môn và thành tích.",
  recruitment: "Đối chiếu CV, giao bài kiểm tra và đánh giá ứng viên.",
  classes: "Sắp xếp lớp, giáo viên, phòng và các ca học phù hợp.",
  enrollments: "Tiếp nhận đăng ký, xác nhận vào lớp và cập nhật kết quả.",
  payments: "Theo dõi học phí từng lớp và đối chiếu giao dịch của học viên.",
  questions: "Ngân hàng câu hỏi theo ngôn ngữ, cấp độ và kỹ năng.",
  news: "Quản lý các bài viết và nội dung trên website.",
  contacts: "Theo dõi yêu cầu tư vấn, học thử và phản hồi học viên.",
  materials: "Tải lên và phân phối tài liệu cho từng lớp học.",
  reports: "Tổng hợp đăng ký theo kỳ và xuất báo cáo Excel.",
  password: "Cập nhật mật khẩu cho tài khoản quản trị của bạn.",
};

const normalize = (value) =>
  value
    .toLocaleLowerCase("vi")
    .normalize("NFD")
    .replace(/\p{M}/gu, "")
    .replaceAll("đ", "d")
    .trim();

export default function AdminShell({
  resources,
  resource,
  onNavigate,
  children,
}) {
  const { user, logout } = useApp();
  const [collapsed, setCollapsed] = useState(false);
  const [mobile, setMobile] = useState(
    () =>
      typeof window !== "undefined" &&
      window.matchMedia("(max-width: 900px)").matches,
  );
  const [mobileOpen, setMobileOpen] = useState(false);
  const [query, setQuery] = useState("");
  const [searchOpen, setSearchOpen] = useState(false);
  const [signingOut, setSigningOut] = useState(false);
  const menuButton = useRef(null);
  const sidebar = useRef(null);
  const searchInput = useRef(null);
  const profile = useRef(null);
  const content = useRef(null);
  const [key, title, Icon] = resources.find(([id]) => id === resource);
  const matches = resources.filter(([, label]) =>
    normalize(label).includes(normalize(query)),
  );
  const showSearch = searchOpen && query.trim().length > 0;
  const initials = (user.name || "Quản trị")
    .trim()
    .split(/\s+/)
    .slice(-2)
    .map((word) => word[0])
    .join("")
    .toLocaleUpperCase("vi");

  useEffect(() => {
    const media = window.matchMedia("(max-width: 900px)");
    function update(event) {
      setMobile(event.matches);
      setMobileOpen(false);
    }
    media.addEventListener("change", update);
    return () => media.removeEventListener("change", update);
  }, []);

  useEffect(() => {
    function escape(event) {
      if (event.key === "Tab" && mobileOpen) {
        const items = [
          menuButton.current,
          ...sidebar.current.querySelectorAll("button"),
        ];
        const first = items[0];
        const last = items[items.length - 1];
        if (event.shiftKey && document.activeElement === first) {
          event.preventDefault();
          last.focus();
        } else if (!event.shiftKey && document.activeElement === last) {
          event.preventDefault();
          first.focus();
        }
      }
      if (event.key !== "Escape") return;
      if (searchOpen) searchInput.current?.focus();
      setSearchOpen(false);
      setQuery("");
      if (profile.current) profile.current.open = false;
      if (mobileOpen) {
        setMobileOpen(false);
        menuButton.current?.focus();
      }
    }
    document.addEventListener("keydown", escape);
    return () => document.removeEventListener("keydown", escape);
  }, [mobileOpen, searchOpen]);

  useEffect(() => {
    if (!mobileOpen) return;
    const previousOverflow = document.body.style.overflow;
    document.body.style.overflow = "hidden";
    sidebar.current?.querySelector('button[aria-current="page"]')?.focus();
    return () => {
      document.body.style.overflow = previousOverflow;
    };
  }, [mobileOpen]);

  function navigate(next) {
    const focusContent = mobileOpen || showSearch || profile.current?.open;
    setQuery("");
    setSearchOpen(false);
    setMobileOpen(false);
    if (profile.current) profile.current.open = false;
    onNavigate(next);
    window.scrollTo(0, 0);
    if (focusContent) {
      requestAnimationFrame(() =>
        content.current?.focus({ preventScroll: true }),
      );
    }
  }

  const toggleLabel = mobile
    ? mobileOpen
      ? "Đóng menu quản trị"
      : "Mở menu quản trị"
    : collapsed
      ? "Mở rộng menu quản trị"
      : "Thu gọn menu quản trị";

  return (
    <div
      className="admin-shell"
      data-collapsed={collapsed}
      data-mobile-open={mobileOpen}
    >
      <a className="skip-link" href="#admin-content">
        Đến nội dung chính
      </a>
      <header className="admin-topbar">
        <div className="admin-topbar-brand">
          <Link
            className="admin-brand"
            to="/admin"
            onClick={() => navigate("overview")}
            aria-label="Vinh Languages — Tổng quan quản trị"
          >
            <span className="admin-brand-mark">
              <GraduationCap size={25} />
            </span>
            <span className="admin-brand-text">
              <strong>Vinh Languages</strong>
              <small>QUẢN TRỊ TRUNG TÂM</small>
            </span>
          </Link>
          <button
            className="admin-menu-toggle admin-icon-button"
            ref={menuButton}
            type="button"
            aria-label={toggleLabel}
            title={toggleLabel}
            aria-controls="admin-navigation"
            aria-expanded={mobile ? mobileOpen : !collapsed}
            onClick={() => {
              if (mobile) {
                if (profile.current) profile.current.open = false;
                setMobileOpen((value) => !value);
              } else {
                setCollapsed((value) => !value);
              }
            }}
          >
            {mobile ? (
              <Menu size={21} />
            ) : collapsed ? (
              <PanelLeftOpen size={21} />
            ) : (
              <PanelLeftClose size={21} />
            )}
          </button>
        </div>

        <div
          className="admin-global-search"
          inert={mobileOpen ? true : undefined}
          onBlur={(event) => {
            if (!event.currentTarget.contains(event.relatedTarget))
              setSearchOpen(false);
          }}
        >
          <Search size={18} aria-hidden="true" />
          <input
            ref={searchInput}
            type="search"
            aria-label="Tìm chức năng quản trị"
            placeholder="Tìm chức năng..."
            value={query}
            onFocus={() => setSearchOpen(true)}
            onChange={(event) => {
              setQuery(event.target.value);
              setSearchOpen(true);
            }}
            onKeyDown={(event) => {
              if (event.key === "Enter" && showSearch && matches.length) {
                event.preventDefault();
                navigate(matches[0][0]);
              }
            }}
          />
          {showSearch && (
            <div
              className="admin-search-results"
              role="region"
              aria-label="Kết quả tìm chức năng"
            >
              {matches.length ? (
                matches.slice(0, 6).map(([id, label, ResultIcon]) => (
                  <button
                    key={id}
                    type="button"
                    onClick={() => navigate(id)}
                    aria-label={`Đi đến ${label}`}
                  >
                    <ResultIcon size={17} /> {label} <ChevronRight size={15} />
                  </button>
                ))
              ) : (
                <p>Không tìm thấy chức năng phù hợp.</p>
              )}
            </div>
          )}
        </div>

        <div
          className="admin-topbar-actions"
          inert={mobileOpen ? true : undefined}
        >
          <Link
            className="admin-website-link"
            to="/"
            aria-label="Xem website"
            title="Xem website"
          >
            <ArrowUpRight size={17} />
            <span>Xem website</span>
          </Link>
          <button
            className="admin-icon-button"
            type="button"
            title="Xem đăng ký mới"
            aria-label="Xem đăng ký mới"
            onClick={() => navigate("enrollments")}
          >
            <Bell size={20} />
          </button>
          <details className="admin-profile" ref={profile}>
            <summary aria-label="Tài khoản quản trị">
              <span className="admin-profile-avatar">{initials}</span>
              <span className="admin-profile-copy">
                <strong>{user.name}</strong>
                <small>Quản trị viên</small>
              </span>
              <ChevronDown size={15} />
            </summary>
            <div className="admin-profile-menu">
              <strong>{user.name}</strong>
              <span>{user.email}</span>
              <button type="button" onClick={() => navigate("password")}>
                Đổi mật khẩu
              </button>
            </div>
          </details>
          <button
            className="admin-icon-button"
            type="button"
            title="Đăng xuất"
            aria-label="Đăng xuất"
            disabled={signingOut}
            onClick={async () => {
              setSigningOut(true);
              try {
                await logout();
              } finally {
                setSigningOut(false);
              }
            }}
          >
            <LogOut size={20} />
          </button>
        </div>
      </header>

      {mobile && mobileOpen && (
        <button
          className="admin-mobile-backdrop"
          type="button"
          aria-label="Đóng thanh điều hướng"
          tabIndex={-1}
          onClick={() => {
            setMobileOpen(false);
            menuButton.current?.focus();
          }}
        />
      )}

      <aside className="admin-sidebar" id="admin-navigation" ref={sidebar}>
        <nav aria-label="Quản trị">
          {groups.map(([label, ids]) => (
            <div className="admin-nav-group" key={label}>
              <h2 className="admin-nav-heading">{label}</h2>
              {ids.map((id) => {
                const [, resourceTitle, NavIcon] = resources.find(
                  ([value]) => value === id,
                );
                return (
                  <button
                    key={id}
                    type="button"
                    title={resourceTitle}
                    aria-label={resourceTitle}
                    aria-current={resource === id ? "page" : undefined}
                    className={resource === id ? "active" : ""}
                    onClick={() => navigate(id)}
                  >
                    <NavIcon className="admin-nav-icon" size={19} />
                    <span className="admin-nav-label">{resourceTitle}</span>
                  </button>
                );
              })}
            </div>
          ))}
        </nav>
        <div className="admin-sidebar-footer">
          <ShieldCheck size={19} />
          <div>
            <strong>Vinh Languages</strong>
            <span>Hệ thống quản lý đào tạo</span>
          </div>
        </div>
      </aside>

      <div
        className="admin-content"
        ref={content}
        id="admin-content"
        tabIndex={-1}
        inert={mobileOpen ? true : undefined}
      >
        <nav className="admin-breadcrumb" aria-label="Đường dẫn quản trị">
          <button
            type="button"
            onClick={() => navigate("overview")}
            aria-label="Về tổng quan quản trị"
          >
            <Home size={14} />
          </button>
          <ChevronRight size={13} aria-hidden="true" />
          <span>Quản trị</span>
          <ChevronRight size={13} aria-hidden="true" />
          <span>{title}</span>
        </nav>
        <div className="admin-page-heading">
          <div className="admin-page-icon">
            <Icon size={27} />
          </div>
          <div className="admin-page-title">
            <h1>{title}</h1>
            <p>{descriptions[key]}</p>
          </div>
          <div className="admin-page-actions">
            {resource === "overview" ? (
              <button
                className="button"
                type="button"
                onClick={() => navigate("reports")}
              >
                Xem báo cáo <ArrowUpRight size={16} />
              </button>
            ) : (
              <span className="admin-access-label">
                <ShieldCheck size={15} /> Quản trị viên
              </span>
            )}
          </div>
        </div>
        <div className="admin-body">{children}</div>
        <div className="admin-content-footer">
          <span>Vinh Languages</span>
          <span>Trung tâm ngoại ngữ</span>
        </div>
      </div>
    </div>
  );
}
