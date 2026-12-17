// A private copy lives only for the lifetime of this React page. Never fall
// through to a network request, even if new actions are added to the panels.
export function createTrialRequest() {
  const bills = [
    {
      enrollmentId: 1,
      courseName: "IELTS Foundation",
      className: "IELTS-F01",
      amount: 3500000,
    },
    {
      enrollmentId: 2,
      courseName: "Tiếng Nhật N3",
      className: "JA-N3-1",
      amount: 3400000,
    },
  ].map((bill) => ({
    ...bill,
    studentName: "Nguyễn Minh An",
    email: "minhan@example.com",
    status: "unpaid",
    isDemo: true,
    canPay: true,
    history: [],
  }));
  let sequence = 10000;
  return async (path, { method = "GET", body } = {}) => {
    if (method === "GET" && ["/payments", "/admin/payments"].includes(path))
      return { mode: "demo", payments: structuredClone(bills) };
    if (method !== "POST") throw new Error("Thao tác không có trong bản thử.");
    const [group, code, action] = path
      .split("/")
      .slice(path.startsWith("/admin/") ? 2 : 1);
    const bill = bills.find((item) =>
      code
        ? item.orderCode === Number(code)
        : item.enrollmentId === body?.enrollmentId,
    );
    if (group !== "payments" || !bill)
      throw new Error("Không tìm thấy lớp mẫu.");
    const now = new Date().toISOString();
    if (
      path === "/payments" &&
      bill.canPay &&
      ["demo", "manual"].includes(body.provider)
    ) {
      const orderCode = ++sequence;
      bill.history.unshift({
        orderCode,
        amount: bill.amount,
        provider: body.provider,
        isDemo: true,
        status: "pending",
        createdAt: now,
        reportedAt: null,
        paidAt: null,
        reference: null,
        reason: null,
        transferNote: body.provider === "manual" ? "VINH " + orderCode : null,
      });
    } else {
      const order = bill.history[0];
      if (order?.status !== "pending")
        throw new Error("Đơn mẫu đã được xử lý.");
      const manual = order.provider === "manual";
      if (manual && action === "report") order.reportedAt = now;
      else if (manual && action === "cancel" && !order.reportedAt) {
        order.status = "cancelled";
        order.reason = "Học viên đã hủy yêu cầu.";
      } else if (
        (manual && action === "resolve") ||
        (!manual && action === "demo")
      ) {
        if (body.result === "paid") {
          const reference = manual
            ? body.reference.trim().toUpperCase()
            : "DEMO-" + order.orderCode;
          if (
            manual &&
            (!body.verified || body.amount !== bill.amount || !reference)
          )
            throw new Error("Hãy kiểm tra lại số tiền và mã giao dịch mẫu.");
          if (bills.some((row) => row.reference === reference))
            throw new Error("Mã giao dịch này đã dùng cho lớp khác.");
          Object.assign(order, { status: "paid", paidAt: now, reference });
        } else if (body.result === "cancelled") {
          order.status = "cancelled";
          order.reason = body.reason || "Bạn đã hủy thanh toán thử.";
        }
      } else throw new Error("Thao tác không có trong bản thử.");
    }
    const latest = bill.history[0];
    Object.assign(bill, latest, { canPay: latest.status === "cancelled" });
    return { ...latest };
  };
}
