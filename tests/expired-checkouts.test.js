import { test } from "node:test";
import assert from "node:assert/strict";
import { connectDatabase } from "../server/database.js";
import { occupiedSeats } from "../server/domain.js";
import { reconcileExpiredCheckouts } from "../server/expired-checkouts.js";

async function fixture(t) {
  const db = await connectDatabase({ dbPath: ":memory:", initialize: false });
  t.after(() => db.close());
  const calls = [];
  const results = new Map();
  const payos = {
    paymentRequests: {
      async get(orderCode) {
        calls.push(orderCode);
        const status = results.get(orderCode);
        if (status === "OFFLINE") throw new Error("timeout");
        const paid = status === "PAID";
        return {
          id: "test" + orderCode,
          orderCode,
          amount: 1000,
          amountPaid: paid ? 1000 : 0,
          amountRemaining: paid ? 0 : 1000,
          transactions: paid
            ? [{ amount: 1000, reference: "TX" + orderCode }]
            : [],
          status,
        };
      },
    },
  };
  const past = new Date(Date.now() - 3_600_000).toISOString();
  const add = async (
    result,
    {
      enrollment = "pending",
      status = "pending",
      provider = "payos",
      expiry = past,
      created = past,
    } = {},
  ) => {
    const orderCode = 1_000_000_000_000 + results.size;
    const { lastInsertRowid: id } = await db
      .prepare(
        "INSERT INTO enrollments(classId,name,email,phone,status) VALUES(1,'Test',?,'',?)",
      )
      .run(orderCode + "@example.com", enrollment);
    await db
      .prepare("INSERT INTO tuition_bills(enrollmentId,amount) VALUES(?,1000)")
      .run(id);
    await db
      .prepare(
        `INSERT INTO payments(enrollmentId,amount,orderCode,provider,isDemo,status,createdAt,qrExpiresAt)
       VALUES(?,1000,?,?,0,?,?,?)`,
      )
      .run(id, orderCode, provider, status, created, expiry);
    results.set(orderCode, result);
    return orderCode;
  };
  return {
    db,
    calls,
    add,
    scan: () => reconcileExpiredCheckouts(db, { payos }),
    status: async (code) =>
      (
        await db
          .prepare("SELECT status FROM payments WHERE orderCode=?")
          .get(code)
      ).status,
  };
}

test("only verified expired payOS orders release seats, even after timeout or missed checkout response", async (t) => {
  const { db, calls, add, scan, status } = await fixture(t);
  await add("EXPIRED", {
    expiry: new Date(Date.now() + 3_600_000).toISOString(),
  });
  await add("EXPIRED", { expiry: null, created: new Date().toISOString() });
  await add("EXPIRED", { provider: "manual" });
  await add("EXPIRED", { enrollment: "confirmed" });
  await add("EXPIRED", { status: "review" });
  const offline = await add("OFFLINE");
  const expired = await add("EXPIRED");
  const pending = await add("PENDING");
  const paid = await add("PAID", { expiry: null });
  const underpaid = await add("UNDERPAID");
  const before = await occupiedSeats(db, 1);
  await reconcileExpiredCheckouts(db, { mode: "off" });
  assert.equal(calls.length, 0);
  await Promise.all([scan(), scan()]);
  await scan();
  assert.deepEqual(calls, [offline, expired, pending, paid, underpaid]);
  assert.equal(await status(offline), "pending");
  assert.equal(await status(expired), "cancelled");
  assert.equal(await status(pending), "pending");
  assert.equal(await status(paid), "paid");
  assert.equal(await status(underpaid), "review");
  assert.equal(await occupiedSeats(db, 1), before - 1);
});

test("catalog reconciliation is bounded per database and rotates past failed requests", async (t) => {
  const { calls, add, scan, status } = await fixture(t);
  const other = await fixture(t);
  for (let i = 0; i < 5; i++) await add("OFFLINE");
  const sixth = await add("EXPIRED");
  await other.add("EXPIRED");
  await Promise.all([scan(), other.scan()]);
  assert.equal(calls.length, 5);
  assert.equal(other.calls.length, 1);
  const later = Date.now() + 61_000;
  t.mock.method(Date, "now", () => later);
  await scan();
  assert.equal(calls[5], sixth);
  assert.equal(await status(sixth), "cancelled");
});
