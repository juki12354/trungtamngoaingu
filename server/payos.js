import { fail } from "./domain.js";
import { currentOrder, resolveOrder } from "./tuition.js";

const unavailable = () =>
  fail(
    502,
    "Chưa xác minh được giao dịch với payOS. Vui lòng kiểm tra lại trước khi chuyển tiền.",
  );
const validId = (id) =>
  typeof id === "string" && /^[a-zA-Z0-9_-]{8,100}$/.test(id);
function checkIdentity(p, data, id) {
  if (
    !validId(id) ||
    (p.linkId && p.linkId !== id) ||
    data.orderCode !== p.orderCode ||
    data.amount !== p.amount
  )
    throw unavailable();
}
async function bindLink(db, p, id, url, qrCode = null, qrExpiresAt = null) {
  if (p.linkId && p.linkId !== id) throw unavailable();
  // A concurrent sync can find the link before create returns its signed QR.
  // Status responses never carry a QR and must not clear one already saved.
  if (p.linkId && (p.qrCode || !qrExpiresAt || p.status !== "pending"))
    return p;
  await db
    .prepare(
      "UPDATE payments SET linkId=?,checkoutUrl=?,qrCode=?,qrExpiresAt=? WHERE id=?",
    )
    .run(id, url, qrCode, qrExpiresAt, p.id);
  return { ...p, linkId: id, checkoutUrl: url, qrCode, qrExpiresAt };
}

export async function checkout(db, config, p, returnPath) {
  const destination =
    config.origin +
    (returnPath ?? "/hoc-vien?tab=payments&enrollment=" + p.enrollmentId);
  const expiredAt = Math.floor(Date.now() / 1000) + 1800;
  let link;
  try {
    link = await config.payos.paymentRequests.create({
      orderCode: p.orderCode,
      amount: p.amount,
      // Some payOS bank connections allow just nine characters. Base 36
      // preserves every digit of our 13-digit order code within that limit.
      description: p.orderCode.toString(36).toUpperCase(),
      returnUrl: destination,
      cancelUrl: destination,
      expiredAt,
    });
  } catch {
    // A timeout or double click can leave a live payOS link even though we
    // missed the response. Reconcile the same order code, never issue a second.
    return synchronize(db, config, p);
  }
  checkIdentity(p, link, link.paymentLinkId);
  if (
    link.currency !== "VND" ||
    link.status !== "PENDING" ||
    link.checkoutUrl !== "https://pay.payos.vn/web/" + link.paymentLinkId
  )
    throw unavailable();
  // Only the SDK-verified create response supplies the bank QR. payOS can
  // omit expiredAt, in which case use the exact deadline sent with this order.
  const expiry = link.expiredAt ?? expiredAt;
  const qrExpiresAt =
    Number.isSafeInteger(expiry) && expiry > 0 && expiry <= 9_999_999_999
      ? new Date(expiry * 1000).toISOString()
      : null;
  const hasQr =
    qrExpiresAt &&
    typeof link.qrCode === "string" &&
    link.qrCode.trim().length > 0 &&
    Buffer.byteLength(link.qrCode, "utf8") <= 2000;
  return db.transaction(async () => {
    const fresh = await currentOrder(db, p.orderCode);
    return bindLink(
      db,
      fresh,
      link.paymentLinkId,
      link.checkoutUrl,
      hasQr ? link.qrCode : null,
      qrExpiresAt,
    );
  });
}

async function review(db, p) {
  if (p.status === "review") return p;
  return resolveOrder(db, p, null, {
    result: "review",
    reason: "Số tiền hoặc mã giao dịch cần được đối soát với payOS.",
  });
}
async function settle(db, p, reference) {
  if (
    typeof reference !== "string" ||
    !reference.trim() ||
    reference.length > 150
  )
    return review(db, p);
  const ref = reference.trim().toUpperCase();
  if (
    await db
      .prepare(
        "SELECT 1 FROM payments WHERE isDemo=0 AND reference=? AND id!=?",
      )
      .get(ref, p.id)
  )
    return review(db, p);
  return resolveOrder(db, p, null, { result: "paid", reference: ref });
}

export async function synchronize(db, config, order) {
  let data;
  try {
    data = await config.payos.paymentRequests.get(order.orderCode);
  } catch {
    throw unavailable();
  }
  checkIdentity(order, data, data.id);
  return db.transaction(async () => {
    const fresh = await currentOrder(db, order.orderCode);
    if (!["pending", "review"].includes(fresh.status)) return fresh;
    const p = await bindLink(
      db,
      fresh,
      data.id,
      "https://pay.payos.vn/web/" + data.id,
    );
    if (data.status === "PAID") {
      if (
        data.amountPaid !== p.amount ||
        data.amountRemaining !== 0 ||
        !Array.isArray(data.transactions) ||
        data.transactions.length !== 1 ||
        data.transactions[0]?.amount !== p.amount
      )
        return review(db, p);
      return settle(db, p, data.transactions[0].reference);
    }
    if (data.status === "UNDERPAID" || data.amountPaid !== 0)
      return review(db, p);
    if (
      ["CANCELLED", "EXPIRED", "FAILED"].includes(data.status) &&
      p.status === "pending"
    )
      return resolveOrder(db, p, null, {
        result: "cancelled",
        reason: "Liên kết payOS đã hủy hoặc hết hạn.",
      });
    return p;
  });
}

export async function webhook(db, config, body) {
  let data;
  try {
    // The SDK verifies the HMAC on data. Browser query strings and the outer
    // webhook envelope are not signed and are never proof of payment.
    data = await config.payos.webhooks.verify(body);
  } catch {
    throw fail(400, "Chữ ký hoặc dữ liệu webhook không hợp lệ.");
  }
  if (data.code !== "00") return;
  await db.transaction(async () => {
    const p = await currentOrder(db, data.orderCode);
    // payOS sends a signed sample to validate the webhook URL.
    if (!p || p.provider !== "payos") return;
    if (!p.linkId) throw fail(503, "Đang xác minh liên kết thanh toán.");
    if (data.paymentLinkId !== p.linkId || data.currency !== "VND")
      throw fail(400, "Thông tin giao dịch không khớp.");
    if (
      p.status === "paid" &&
      data.amount === p.amount &&
      p.reference === data.reference.trim().toUpperCase()
    )
      return;
    if (!["pending", "review"].includes(p.status))
      throw fail(409, "Giao dịch cần kiểm tra lại.");
    if (data.amount !== p.amount) return review(db, p);
    return settle(db, p, data.reference);
  });
}
