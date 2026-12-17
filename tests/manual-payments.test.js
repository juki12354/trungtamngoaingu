import test from "node:test";
import assert from "node:assert/strict";
import { createApp } from "./helpers/app.js";

const bank = { name: "Sample Bank", account: "TEST12345", owner: "TRUNG TAM" };
const manual = (enrollmentId) => ({ enrollmentId, provider: "manual" });
const approve = (amount, reference) => ({
  result: "paid",
  amount,
  reference,
  verified: true,
});

async function setup(t, payments = { mode: "manual", bank }) {
  const app = await createApp({ dbPath: ":memory:", demo: true, payments });
  const db = app.locals.db;
  const server = app.listen(0, "127.0.0.1");
  await new Promise((resolve) => server.once("listening", resolve));
  t.after(async () => {
    await new Promise((resolve) => server.close(resolve));
    await db.close();
  });
  const base = `http://127.0.0.1:${server.address().port}/api`;
  function client() {
    let cookie;
    return async (path, method = "GET", data, status = 200) => {
      const response = await fetch(base + path, {
        method,
        headers: {
          "Content-Type": "application/json",
          ...(cookie && { Cookie: cookie }),
        },
        body: JSON.stringify(data),
      });
      cookie = response.headers.get("set-cookie")?.split(";")[0] || cookie;
      const body = await response.json();
      assert.equal(
        response.status,
        status,
        `${method} ${path}: ${body.error?.message || response.status}`,
      );
      return body;
    };
  }
  const admin = client(),
    student = client();
  const { user: reviewer } = await admin("/auth/login", "POST", {
    email: "admin@vinhenglish.vn",
    password: "Admin@123456",
  });
  const { user } = await student("/auth/login", "POST", {
    email: "hocvien@example.com",
    password: "Student@123456",
  });
  const { classes, courses } = await student("/catalog");
  const open = classes.filter(
    (c) =>
      c.id !== 1 &&
      c.effectiveStatus === "enrolling" &&
      c.enrolled < c.capacity &&
      courses.some((co) => co.id === c.courseId && co.tuition > 0),
  );
  async function enroll(cls, status = "confirmed") {
    const { id } = await student(
      "/enrollments",
      "POST",
      {
        name: user.name,
        email: user.email,
        phone: user.phone,
        classId: cls.id,
        tuition: 1,
        amount: 1,
      },
      201,
    );
    if (status !== "pending")
      await admin(`/admin/enrollments/${id}`, "PATCH", { status });
    return id;
  }
  return { db, client, admin, student, reviewer, user, enroll, open, courses };
}

test("manual orders belong to the student and retain the original course fee", async (t) => {
  const {
    client,
    admin,
    student,
    enroll,
    open: [cls],
    courses,
  } = await setup(t);
  const fee = courses.find((c) => c.id === cls.courseId).tuition;
  const id = await enroll(cls, "pending");
  await admin(`/admin/courses/${cls.courseId}`, "PATCH", {
    tuition: fee + 100,
  });
  await admin(`/admin/enrollments/${id}`, "PATCH", { status: "confirmed" });
  const other = client();
  await other("/payments", "GET", undefined, 401);
  await other(
    "/auth/register",
    "POST",
    {
      name: "Học viên khác",
      email: "other@example.com",
      phone: "0912345678",
      password: "OtherStudent123",
    },
    201,
  );
  assert.deepEqual((await other("/payments")).payments, []);
  await other("/payments", "POST", manual(id), 404);
  await student("/admin/payments", "GET", undefined, 403);
  await student("/payments", "POST", { ...manual(id), amount: 1 }, 400);
  await student(
    "/payments",
    "POST",
    { enrollmentId: id, provider: "demo" },
    409,
  );
  const start = () => student("/payments", "POST", manual(id));
  const [order, retry] = await Promise.all([start(), start()]);
  assert.deepEqual(retry, order);
  assert.equal(order.amount, fee);
  assert.equal(order.isDemo, false);
  assert.deepEqual(order.bank, bank);
  assert.equal(order.transferNote, `VINH ${order.orderCode}`);
  const path = `/payments/${order.orderCode}`;
  await other(path + "/report", "POST", undefined, 404);
  await other(path + "/cancel", "POST", undefined, 404);
  await student(path + "/demo", "POST", { result: "paid" }, 404);
  await student(
    "/admin" + path + "/resolve",
    "POST",
    approve(fee, "TEST1"),
    403,
  );
  assert.equal((await start()).status, "pending");
});

test("reported transfers require verified matching funds, a unique reference and one audited approval", async (t) => {
  const { db, student, admin, user, reviewer, enroll, open } = await setup(t);
  const id = await enroll(open[0]);
  const { orderCode, amount } = await student("/payments", "POST", manual(id));
  const path = `/payments/${orderCode}`;
  const report = () => student(path + "/report", "POST");
  const [a, b] = await Promise.all([report(), report()]);
  assert.deepEqual(a, b);
  assert.ok(a.reportedAt);
  assert.equal(a.paidAt, null);
  await student(path + "/cancel", "POST", undefined, 409);
  const resolve = "/admin" + path + "/resolve";
  const decision = approve(amount, "test-1234");
  await admin(resolve, "POST", { ...decision, verified: false }, 400);
  await admin(resolve, "POST", { ...decision, amount: amount - 1 }, 409);
  const accept = () => admin(resolve, "POST", decision);
  const [paid, repeat] = await Promise.all([accept(), accept()]);
  assert.deepEqual(paid, repeat);
  assert.ok(paid.paidAt);
  assert.equal(paid.reference, "TEST-1234");
  const log = await db
    .prepare(
      "SELECT action,actorId FROM audit_logs WHERE resource='payments' ORDER BY id",
    )
    .all();
  assert.deepEqual(
    log.map((r) => [r.action, r.actorId]),
    [
      ["create", user.id],
      ["reported", user.id],
      ["manual-paid", reviewer.id],
    ],
  );
  await student("/payments", "POST", manual(id), 409);
  const next = await student(
    "/payments",
    "POST",
    manual(await enroll(open[1])),
  );
  await admin(
    `/admin/payments/${next.orderCode}/resolve`,
    "POST",
    approve(next.amount, paid.reference),
    409,
  );
  for (const status of ["pending", "cancelled"])
    await admin(`/admin/enrollments/${id}`, "PATCH", { status }, 409);
  await admin(`/admin/enrollments/${id}`, "DELETE", undefined, 409);
  await admin(
    `/admin/classes/${open[0].id}`,
    "PATCH",
    { status: "cancelled" },
    409,
  );
  const rows = (await admin("/admin/payments")).payments;
  assert.equal(rows.find((r) => r.orderCode === orderCode).status, "paid");
  assert.equal(
    rows.find((r) => r.orderCode === next.orderCode).status,
    "pending",
  );
});

test("demo transfers allow cancellation and rejected retries without exposing bank details", async (t) => {
  const { student, admin, enroll, open } = await setup(t, { mode: "demo" });
  const id = await enroll(open[0]);
  const start = () => student("/payments", "POST", manual(id));
  const first = await start();
  assert.equal(first.bank, null);
  assert.equal(first.isDemo, true);
  await student(
    `/payments/${first.orderCode}/demo`,
    "POST",
    { result: "paid" },
    404,
  );
  await student(
    "/payments",
    "POST",
    { enrollmentId: id, provider: "demo" },
    409,
  );
  await student(`/payments/${first.orderCode}/cancel`, "POST");
  const second = await start();
  await student(`/payments/${second.orderCode}/report`, "POST");
  const reason = "Chưa nhận được tiền.";
  await admin(`/admin/payments/${second.orderCode}/resolve`, "POST", {
    result: "cancelled",
    reason,
  });
  const third = await start();
  const row = (await student("/payments")).payments.find(
    (r) => r.enrollmentId === id,
  );
  assert.equal(row.history[1].reason, reason);
  assert.deepEqual(
    row.history.map((r) => r.status),
    ["pending", "cancelled", "cancelled"],
  );
  assert.deepEqual(
    row.history.map((r) => r.orderCode),
    [third.orderCode, second.orderCode, first.orderCode],
  );
});

test("legacy, pending, cancelled and free enrollments cannot be charged", async (t) => {
  const { student, admin, enroll, open } = await setup(t);
  const [legacy] = (await student("/payments")).payments;
  assert.equal(legacy.status, "legacy");
  assert.equal(legacy.canPay, false);
  await student("/payments", "POST", manual(legacy.enrollmentId), 409);
  const id = await enroll(open[0], "pending");
  await student("/payments", "POST", manual(id), 404);
  await admin(`/admin/enrollments/${id}`, "PATCH", { status: "cancelled" });
  await student("/payments", "POST", manual(id), 404);
  await admin(`/admin/courses/${open[1].courseId}`, "PATCH", { tuition: 0 });
  const freeId = await enroll(open[1]);
  const free = (await student("/payments")).payments.find(
    (r) => r.enrollmentId === freeId,
  );
  assert.equal(free.status, "free");
  assert.equal(free.canPay, false);
  await student("/payments", "POST", manual(freeId), 409);
});
