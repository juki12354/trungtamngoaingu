import { createHash, randomBytes } from "node:crypto";
import { z } from "zod";
import { fail } from "./domain.js";
import { checkout, synchronize } from "./payos.js";
import { checkoutSummary, currentOrder, reserve } from "./tuition.js";

const digest = (value) => createHash("sha256").update(value).digest("hex");
const cookieName = "vec_checkout=";
const action = z.discriminatedUnion("action", [
  z.strictObject({ action: z.literal("start") }),
  z.strictObject({
    action: z.literal("sync"),
    orderCode: z.number().int().positive(),
  }),
]);

export async function enableGuestCheckout(db, res, id) {
  const token = randomBytes(32).toString("hex");
  const maxAge = 60 * 60 * 1000;
  await db
    .prepare(
      "UPDATE tuition_bills SET guestHash=?,guestUntil=? WHERE enrollmentId=?",
    )
    .run(digest(token), new Date(Date.now() + maxAge).toISOString(), id);
  res.cookie("vec_checkout", token, {
    httpOnly: true,
    secure: process.env.NODE_ENV === "production",
    sameSite: "lax",
    path: "/api/enrollments/" + id + "/checkout",
    maxAge,
  });
}

function access(req) {
  const token = req.headers.cookie
    ?.split(";")
    .map((s) => s.trim())
    .find((s) => s.startsWith(cookieName))
    ?.slice(cookieName.length);
  return {
    enrollmentId: z.coerce
      .number()
      .int()
      .positive()
      .max(2147483647)
      .parse(req.params.id),
    userId: req.user?.id ?? null,
    guestHash: token ? digest(token) : null,
  };
}

// The registration page never needs the student's full account or payment history.
// A reload only reads. A new order requires a successful submission or an explicit retry.
export function mountEnrollmentCheckout(app, { db, config, submitLimit }) {
  const path = "/api/enrollments/:id/checkout";
  app.get(path, async (req, res) => {
    res.json(await checkoutSummary(db, config, access(req)));
  });
  app.post(path, submitLimit, async (req, res) => {
    if (!config.payos)
      throw fail(409, "Trung tâm chưa mở thanh toán qua payOS.");
    const owner = access(req);
    const data = action.parse(req.body);
    if (data.action === "start") {
      const order = await db.transaction(() =>
        reserve(
          db,
          config,
          owner.userId,
          {
            enrollmentId: owner.enrollmentId,
            provider: "payos",
          },
          owner.guestHash,
        ),
      );
      if (!order.checkoutUrl)
        await checkout(
          db,
          config,
          order,
          "/dang-ky?checkout=" + owner.enrollmentId,
        );
    } else {
      const fee = await checkoutSummary(db, config, owner);
      if (fee.orderCode !== data.orderCode || fee.provider !== "payos")
        throw fail(404, "Không tìm thấy giao dịch của đăng ký này.");
      if (["pending", "review"].includes(fee.status)) {
        await synchronize(db, config, await currentOrder(db, fee.orderCode));
      }
    }
    res.json(await checkoutSummary(db, config, owner));
  });
}
