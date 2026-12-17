import { z } from "zod";
import { fail } from "./domain.js";
import {
  audit,
  currentOrder,
  now,
  publicOrder,
  reserve,
  resolveOrder,
  tuitionList,
} from "./tuition.js";
import { checkout, synchronize, webhook } from "./payos.js";

const start = z.strictObject({
  enrollmentId: z.number().int().positive().max(2147483647),
  provider: z.enum(["demo", "manual", "payos"]),
});
const decision = z.discriminatedUnion("result", [
  z.strictObject({
    result: z.literal("paid"),
    verified: z.literal(true),
    amount: z.number().int().positive(),
    reference: z
      .string()
      .trim()
      .regex(/^[A-Za-z0-9._/-]{4,64}$/, "Mã giao dịch không hợp lệ.")
      .toUpperCase(),
  }),
  z.strictObject({
    result: z.literal("cancelled"),
    reason: z.string().trim().min(3).max(300),
  }),
]);

// Mount after the /api/admin authentication + role middleware, before its generic CRUD routes.
export function mountPayments(app, { db, requireUser, submitLimit, config }) {
  const demo = config.mode === "demo";
  const student = (req, _res, next) =>
    next(
      req.user.role === "student"
        ? null
        : fail(403, "Vui lòng dùng tài khoản học viên."),
    );
  async function find(req, provider) {
    const code = z.coerce.number().int().positive().parse(req.params.orderCode);
    const p = await currentOrder(db, code);
    if (
      !p ||
      Boolean(p.isDemo) !== demo ||
      p.provider !== provider ||
      (req.user.role !== "admin" && p.userId !== req.user.id)
    )
      throw fail(404, "Không tìm thấy giao dịch.");
    return p;
  }
  const changed = (handler) => async (req, res) => {
    const p = await db.transaction(() => handler(req));
    res.json(publicOrder(p, config));
  };
  app.get("/api/payments", requireUser, student, async (req, res) => {
    res.json(await tuitionList(db, config, req.user.id));
  });
  app.get("/api/admin/payments", async (_req, res) => {
    res.json(await tuitionList(db, config));
  });

  app.post(
    "/api/payments",
    requireUser,
    student,
    submitLimit,
    async (req, res) => {
      const data = start.parse(req.body);
      const p = await db.transaction(() =>
        reserve(db, config, req.user.id, data),
      );
      // Never wait on a network call while holding the global DB write lock.
      const result =
        p.provider === "payos" && !p.checkoutUrl
          ? await checkout(db, config, p)
          : p;
      res.json(publicOrder(result, config));
    },
  );

  app.post(
    "/api/payments/:orderCode/sync",
    requireUser,
    submitLimit,
    async (req, res) => {
      const p = await find(req, "payos");
      if (!config.payos) throw fail(503, "Kết nối payOS đang tạm ngưng.");
      const result = ["pending", "review"].includes(p.status)
        ? await synchronize(db, config, p)
        : p;
      res.json(publicOrder(result, config));
    },
  );
  app.post("/api/payments/payos/webhook", async (req, res) => {
    if (!config.payos) throw fail(503, "Kết nối payOS đang tạm ngưng.");
    await webhook(db, config, req.body);
    res.json({ ok: true });
  });

  if (demo)
    app.post(
      "/api/payments/:orderCode/demo",
      requireUser,
      student,
      submitLimit,
      changed(async (req) => {
        const p = await find(req, "demo");
        const { result } = z
          .strictObject({ result: z.enum(["paid", "cancelled"]) })
          .parse(req.body);
        return resolveOrder(db, p, req.user.id, {
          result,
          reference: result === "paid" ? "DEMO-" + p.orderCode : null,
        });
      }),
    );

  app.post(
    "/api/payments/:orderCode/report",
    requireUser,
    student,
    submitLimit,
    changed(async (req) => {
      const p = await find(req, "manual");
      if (p.status !== "pending") throw fail(409, "Giao dịch đã được xử lý.");
      if (p.reportedAt) return p;
      await db
        .prepare("UPDATE payments SET reportedAt=? WHERE id=?")
        .run(now(), p.id);
      await audit(db, p, req.user.id, "reported");
      return currentOrder(db, p.orderCode);
    }),
  );
  app.post(
    "/api/payments/:orderCode/cancel",
    requireUser,
    student,
    submitLimit,
    changed(async (req) => {
      const p = await find(req, "manual");
      if (p.reportedAt)
        throw fail(
          409,
          "Bạn đã báo chuyển tiền. Vui lòng đợi trung tâm kiểm tra.",
        );
      return resolveOrder(db, p, req.user.id, {
        result: "cancelled",
        reason: "Học viên đã hủy trước khi chuyển tiền.",
      });
    }),
  );
  app.post(
    "/api/admin/payments/:orderCode/resolve",
    submitLimit,
    changed(async (req) => {
      const p = await find(req, "manual");
      const data = decision.parse(req.body);
      if (data.result === "paid" && data.amount !== p.amount)
        throw fail(
          409,
          "Số tiền đã nhận không khớp học phí. Hãy đối chiếu lại.",
        );
      return resolveOrder(db, p, req.user.id, data);
    }),
  );
}
