import { randomInt } from "node:crypto";
import {
  assertEnrolling,
  assertSeatAvailable,
  classStatus,
  fail,
} from "./domain.js";

// Capture the price when the registration is submitted. For applications already
// pending at rollout, first approval captures it. Never bill past approvals retroactively.
export async function snapshotTuition(db, enrollmentId) {
  await db
    .prepare(
      `INSERT INTO tuition_bills(enrollmentId, amount)
    SELECT e.id, co.tuition FROM enrollments e
    JOIN classes c ON c.id=e.classId JOIN courses co ON co.id=c.courseId
    WHERE e.id=? ON CONFLICT(enrollmentId) DO NOTHING`,
    )
    .run(enrollmentId);
}

export async function protectTuition(db, field, id) {
  const key = field === "classId" ? "e.classId" : "e.id";
  const active = await db
    .prepare(
      `SELECT 1 FROM payments p JOIN enrollments e ON e.id=p.enrollmentId
    WHERE ${key}=? AND p.status!='cancelled' LIMIT 1`,
    )
    .get(id);
  if (active)
    throw fail(
      409,
      "Đã có giao dịch học phí. Cần đối soát trước khi thay đổi trạng thái.",
    );
}

export const now = () => new Date().toISOString();
export const note = (orderCode) => "VINH " + orderCode;
export const currentOrder = (db, code) =>
  db
    .prepare(
      `SELECT p.*,e.userId
  FROM payments p JOIN enrollments e ON e.id=p.enrollmentId WHERE p.orderCode=?`,
    )
    .get(code);
export const audit = (db, p, actorId, action) =>
  db
    .prepare(
      "INSERT INTO audit_logs(actorId,action,resource,recordId) VALUES (?,?, 'payments', ?)",
    )
    .run(actorId, action, p.id);

export function publicOrder(p, config) {
  const {
    amount,
    provider,
    orderCode,
    status,
    createdAt,
    paidAt,
    reportedAt,
    reference,
    reason,
  } = p;
  const pending = status === "pending";
  const payosPending = pending && provider === "payos" && config.payos;
  const qrExpiresAt = payosPending ? p.qrExpiresAt : null;
  return {
    amount,
    provider,
    orderCode,
    status,
    createdAt,
    paidAt,
    reportedAt,
    reference,
    reason,
    isDemo: Boolean(p.isDemo),
    transferNote: provider === "manual" ? note(orderCode) : null,
    checkoutUrl: payosPending ? p.checkoutUrl : null,
    qrCode: Date.parse(qrExpiresAt) > Date.now() ? p.qrCode : null,
    qrExpiresAt,
    bank: pending && config.bank && p.bank ? JSON.parse(p.bank) : null,
  };
}

const billQuery = `SELECT e.id AS enrollmentId, e.name AS studentName, e.email,
  e.status AS enrollmentStatus, c.id AS classId, c.startDate, c.endDate, c.capacity,
  co.name AS courseName, c.name AS className, c.status AS classStatus,
  b.amount FROM enrollments e JOIN classes c ON c.id=e.classId
  JOIN courses co ON co.id=c.courseId LEFT JOIN tuition_bills b ON b.enrollmentId=e.id
  WHERE e.status IN ('confirmed','pending')`;

function canStart(bill, config) {
  if (!bill.amount || config.mode === "off" || bill.classStatus === "cancelled")
    return false;
  return (
    bill.enrollmentStatus === "confirmed" ||
    (Boolean(config.payos) &&
      classStatus({ ...bill, status: bill.classStatus }) === "enrolling")
  );
}

// A guest's short-lived cookie authorizes only the registration it was issued
// for and stops working as soon as the center links a student account.
export async function checkoutBill(db, enrollmentId, userId, guestHash) {
  const owner = userId
    ? "e.userId=?"
    : "e.userId IS NULL AND b.guestHash=? AND b.guestUntil>?";
  const bill = await db
    .prepare(billQuery + " AND e.id=? AND " + owner)
    .get(enrollmentId, ...(userId ? [userId] : [guestHash ?? null, now()]));
  if (!bill)
    throw fail(
      404,
      "Không tìm thấy học phí. Hãy dùng tài khoản hoặc trình duyệt đã đăng ký lớp.",
    );
  return bill;
}

export async function checkoutSummary(
  db,
  config,
  { enrollmentId, userId, guestHash },
) {
  const bill = await checkoutBill(db, enrollmentId, userId, guestHash);
  const order = await db
    .prepare(
      "SELECT * FROM payments WHERE enrollmentId=? AND isDemo=0 ORDER BY id DESC LIMIT 1",
    )
    .get(enrollmentId);
  const { courseName, className, amount, enrollmentStatus } = bill;
  return {
    enrollmentId,
    courseName,
    className,
    amount,
    enrollmentStatus,
    status: order?.status || "unpaid",
    ...(order?.provider === "payos" && publicOrder(order, config)),
    canPay:
      Boolean(config.payos) &&
      canStart(bill, config) &&
      (!order || order.status === "cancelled"),
  };
}

export async function tuitionList(db, config, userId) {
  const { mode } = config;
  const own = userId ? " AND e.userId=?" : "";
  const args = userId ? [userId] : [];
  const visible = config.payos
    ? " AND (e.status='confirmed' OR b.amount>0)"
    : " AND (e.status='confirmed' OR EXISTS (SELECT 1 FROM payments p WHERE p.enrollmentId=e.id AND p.isDemo=0))";
  const bills = await db
    .prepare(billQuery + visible + own + " ORDER BY e.id DESC")
    .all(...args);
  const orders = await db
    .prepare(
      `SELECT p.* FROM payments p JOIN enrollments e ON e.id=p.enrollmentId
    WHERE p.isDemo=? AND e.status IN ('pending','confirmed')` +
        own +
        " ORDER BY p.id DESC",
    )
    .all(Number(mode === "demo"), ...args);
  const groups = new Map();
  for (const order of orders) {
    if (!groups.has(order.enrollmentId)) groups.set(order.enrollmentId, []);
    groups.get(order.enrollmentId).push(publicOrder(order, config));
  }
  const payments = bills.map((bill) => {
    const history = groups.get(bill.enrollmentId) || [];
    const latest = history[0] || {
      isDemo: mode === "demo",
      orderCode: null,
      provider: null,
      createdAt: null,
      paidAt: null,
      reference: null,
      checkoutUrl: null,
      qrCode: null,
      qrExpiresAt: null,
      bank: null,
      status:
        bill.amount === null ? "legacy" : bill.amount === 0 ? "free" : "unpaid",
    };
    return {
      enrollmentId: bill.enrollmentId,
      enrollmentStatus: bill.enrollmentStatus,
      studentName: bill.studentName,
      email: bill.email,
      amount: bill.amount,
      className: bill.className,
      courseName: bill.courseName,
      ...latest,
      history,
      canPay:
        canStart(bill, config) &&
        ["unpaid", "cancelled"].includes(latest.status),
    };
  });
  return { mode, payments };
}

export async function reserve(
  db,
  config,
  userId,
  { enrollmentId, provider },
  guestHash,
) {
  const { mode } = config;
  const isDemo = Number(mode === "demo");
  const enabled = isDemo
    ? ["manual", "demo"]
    : [...(config.bank ? ["manual"] : []), ...(config.payos ? ["payos"] : [])];
  if (!enabled.includes(provider))
    throw fail(409, "Phương thức thanh toán chưa được bật.");
  const bill = await checkoutBill(db, enrollmentId, userId, guestHash);
  if (bill.enrollmentStatus === "pending" && provider !== "payos")
    throw fail(404, "Lớp chưa được xác nhận để thanh toán theo cách này.");
  if (!bill.amount || bill.classStatus === "cancelled")
    throw fail(409, "Đăng ký này không có khoản học phí cần thanh toán.");
  const existing = await db
    .prepare(
      "SELECT * FROM payments WHERE enrollmentId=? AND isDemo=? AND status!='cancelled'",
    )
    .get(enrollmentId, isDemo);
  if (existing) {
    if (existing.status === "pending" && existing.provider === provider)
      return existing;
    throw fail(
      409,
      "Đã có giao dịch cho lớp này. Vui lòng tải lại để xem trạng thái.",
    );
  }
  if (bill.enrollmentStatus === "pending") {
    const cls = { ...bill, id: bill.classId, status: bill.classStatus };
    assertEnrolling(cls);
    await assertSeatAvailable(db, cls, enrollmentId);
  }
  const orderCode = randomInt(1_000_000_000_000, 10_000_000_000_000);
  const bank =
    provider === "manual" && config.bank ? JSON.stringify(config.bank) : null;
  await db
    .prepare(
      `INSERT INTO payments(enrollmentId,amount,orderCode,provider,isDemo,status,createdAt,bank)
    VALUES(?,?,?,?,?,'pending',?,?)`,
    )
    .run(enrollmentId, bill.amount, orderCode, provider, isDemo, now(), bank);
  const order = await currentOrder(db, orderCode);
  await audit(db, order, userId, "create");
  return order;
}

// All status transitions are serialized with enrollment writes, including
// simultaneous webhook deliveries and manual decisions by different admins.
export async function resolveOrder(
  db,
  order,
  actorId,
  { result, reference, reason },
) {
  if (
    order.status === "paid" &&
    result === "paid" &&
    order.reference === reference
  )
    return order;
  if (!["pending", "review"].includes(order.status))
    throw fail(409, "Giao dịch đã được xử lý.");
  if (
    reference &&
    (await db
      .prepare(
        "SELECT 1 FROM payments WHERE isDemo=? AND reference=? AND id!=?",
      )
      .get(order.isDemo, reference, order.id))
  )
    throw fail(409, "Mã giao dịch đã được dùng cho khoản thu khác.");
  const time = now();
  await db
    .prepare(
      `UPDATE payments SET status=?, paidAt=?, reference=?, reason=?, resolvedBy=?, resolvedAt=?
    WHERE id=?`,
    )
    .run(
      result,
      result === "paid" ? time : null,
      reference ?? null,
      reason ?? null,
      actorId,
      time,
      order.id,
    );
  await audit(db, order, actorId, order.provider + "-" + result);
  return currentOrder(db, order.orderCode);
}
