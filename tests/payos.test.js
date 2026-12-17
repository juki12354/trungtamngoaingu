import { test } from "node:test";
import assert from "node:assert/strict";
import { createHmac } from "node:crypto";
import { createApp } from "./helpers/app.js";
import { paymentConfig } from "../server/payment-config.js";
import { snapshotTuition } from "../server/tuition.js";

const env = {
  PAYMENT_MODE: "both",
  PAYMENT_PUBLIC_URL: "https://school.example.com",
  PAYOS_CLIENT_ID: "test-client",
  PAYOS_API_KEY: "fake-key",
  PAYOS_CHECKSUM_KEY: "test-only-checksum",
  PAYMENT_BANK_NAME: "Bank",
  PAYMENT_BANK_ACCOUNT: "TEST12345",
  PAYMENT_BANK_OWNER: "TEST CENTER",
};

function sign(data) {
  const sorted = Object.keys(data)
    .sort()
    .map((key) => {
      const v = data[key];
      return key + "=" + (Array.isArray(v) ? JSON.stringify(v) : (v ?? ""));
    })
    .join("&");
  return createHmac("sha256", env.PAYOS_CHECKSUM_KEY)
    .update(sorted)
    .digest("hex");
}
const envelope = (data) => ({
  success: true,
  code: "00",
  desc: "success",
  data,
  signature: sign(data),
});

test("payment config only enables explicitly configured channels and never demo checkout in production", () => {
  assert.equal(
    paymentConfig(
      { NODE_ENV: "production", PAYMENT_MODE: "demo" },
      { demo: true },
    ).mode,
    "off",
  );
  assert.equal(paymentConfig({}, { demo: false }).mode, "off");
  assert.equal(paymentConfig({}, { demo: true }).mode, "demo");
  assert.equal(paymentConfig(env, { demo: true }).mode, "off");
  assert.equal(
    paymentConfig({ ...env, PAYMENT_MODE: "manual" }).mode,
    "manual",
  );
  assert.equal(paymentConfig({ ...env, PAYMENT_MODE: "payos" }).mode, "payos");
  for (const changes of [
    { PAYOS_CHECKSUM_KEY: "" },
    { PAYMENT_BANK_ACCOUNT: "" },
    { PAYMENT_PUBLIC_URL: "http://school.example.com" },
  ])
    assert.equal(paymentConfig({ ...env, ...changes }).mode, "off");
});

// Use the installed SDK for request signing, response verification and webhook
// verification. The only simulated layer is the network transport.
async function fixture(t) {
  const gateway = {
    requests: [],
    createFields: { qrCode: "000201010212-TEST-ONLY" },
    status: "PENDING",
    invalid: false,
    timeout: false,
  };
  const payments = paymentConfig(env, {
    fetch: async (url, options) => {
      const post = options.method === "POST";
      const input = post ? JSON.parse(options.body) : null;
      if (post) gateway.requests.push(input);
      const { orderCode, amount, description } = gateway.requests.at(-1);
      const id = "abcdef" + orderCode;
      gateway.notification = {
        orderCode,
        amount,
        description,
        accountNumber: "TEST12345",
        reference: "TX" + orderCode,
        transactionDateTime: "2026-12-17 09:00:00",
        currency: "VND",
        paymentLinkId: id,
        code: "00",
        desc: "success",
      };
      if (post && gateway.timeout) throw new Error("Gateway timeout");
      const paid = gateway.status === "PAID";
      const data = post
        ? {
            orderCode,
            amount,
            description,
            paymentLinkId: id,
            currency: "VND",
            status: "PENDING",
            checkoutUrl: "https://pay.payos.vn/web/" + id,
            ...gateway.createFields,
          }
        : {
            id,
            orderCode,
            amount,
            amountPaid: paid ? amount : 0,
            amountRemaining: paid ? 0 : amount,
            transactions: paid ? [{ amount, reference: "TX" + orderCode }] : [],
            status: gateway.status,
          };
      const payload = envelope(data);
      if (gateway.invalid) payload.signature = "0".repeat(64);
      return Response.json(payload);
    },
  });
  const app = await createApp({ dbPath: ":memory:", demo: true, payments });
  const db = app.locals.db,
    server = app.listen(0, "127.0.0.1");
  await new Promise((r) => server.once("listening", r));
  t.after(async () => {
    await new Promise((r) => server.close(r));
    await db.close();
  });
  const url = "http://127.0.0.1:" + server.address().port + "/api";
  let cookie;
  const call = async (path, body, auth = true, method) => {
    const response = await fetch(url + path, {
      method: method ?? (body ? "POST" : "GET"),
      headers: {
        "Content-Type": "application/json",
        ...(auth && { Cookie: typeof auth === "string" ? auth : cookie }),
      },
      body: JSON.stringify(body),
    });
    if (path === "/auth/login")
      cookie = response.headers.get("set-cookie").split(";")[0];
    return {
      status: response.status,
      body: await response.json(),
      cookie: response.headers.get("set-cookie"),
    };
  };
  await call("/auth/login", {
    email: "hocvien@example.com",
    password: "Student@123456",
  });
  const { id } = await db
    .prepare(
      "SELECT id FROM enrollments WHERE status='confirmed' ORDER BY id LIMIT 1",
    )
    .get();
  await snapshotTuition(db, id);
  const current = async () =>
    (await call("/payments")).body.payments.find((p) => p.enrollmentId === id);
  return {
    gateway,
    db,
    id,
    call,
    current,
    start: () => call("/payments", { enrollmentId: id, provider: "payos" }),
    notify: (body) => call("/payments/payos/webhook", body, false),
  };
}

test("new registrations show payOS for the right browser, keep approval separate and reuse orders", async (t) => {
  const { call, db, gateway, notify } = await fixture(t);
  const { classes, courses, payosEnabled } = (await call("/catalog")).body;
  assert.equal(payosEnabled, true);
  const cls = classes.find(
    (c) =>
      c.effectiveStatus === "enrolling" &&
      !c.enrolled &&
      courses.some((co) => co.id === c.courseId && co.tuition > 0),
  );
  const form = {
    name: "Học thử",
    classId: cls.id,
    phone: "0901234567",
    email: "guest@example.com",
  };
  const guest = await call("/enrollments", form, false);
  const student = await call("/enrollments", form);
  for (const registration of [guest, student]) {
    assert.equal(registration.status, 201);
    assert.equal(registration.body.showCheckout, true);
  }
  const session = guest.cookie.split(";")[0];
  assert.match(guest.cookie, /HttpOnly/);
  const path = "/enrollments/" + guest.body.id + "/checkout";
  const own = "/enrollments/" + student.body.id + "/checkout";
  const start = { action: "start" };
  const amount = courses.find((co) => co.id === cls.courseId).tuition;
  await db.prepare("UPDATE courses SET tuition=1 WHERE id=?").run(cls.courseId);
  for (const auth of [false, true, "vec_checkout=wrong"]) {
    assert.equal((await call(path, undefined, auth)).status, 404);
    assert.equal((await call(path, start, auth)).status, 404);
  }
  assert.equal((await call(own, start, session)).status, 404);
  assert.equal((await call(own, { ...start, amount: 1 })).status, 400);
  assert.equal(
    (
      await call("/payments", {
        provider: "manual",
        enrollmentId: student.body.id,
      })
    ).status,
    404,
  );
  assert.equal(gateway.requests.length, 0);
  const opened = await call(path, start, session);
  assert.equal(opened.status, 200);
  assert.equal(opened.body.amount, amount);
  assert.equal(opened.body.qrCode, gateway.createFields.qrCode);
  assert.equal(opened.body.enrollmentStatus, "pending");
  assert.equal(opened.body.email, undefined);
  assert.equal(
    gateway.requests[0].returnUrl,
    env.PAYMENT_PUBLIC_URL + "/dang-ky?checkout=" + guest.body.id,
  );
  assert.equal(
    (await call(path, start, session)).body.orderCode,
    opened.body.orderCode,
  );
  assert.equal(gateway.requests.length, 1);
  const fee = (await call(own, start)).body;
  assert.equal(fee.amount, amount);
  assert.equal(fee.status, "pending");
  assert.equal(fee.qrCode, gateway.createFields.qrCode);
  const sync = { action: "sync", orderCode: fee.orderCode };
  assert.equal((await call(path, sync, session)).status, 404);
  assert.equal((await call(own, sync)).body.status, "pending");
  assert.equal((await notify(envelope(gateway.notification))).status, 200);
  const paid = (await call(own)).body;
  assert.equal(paid.status, "paid");
  assert.equal(paid.enrollmentStatus, "pending");
  assert.equal(paid.canPay, false);
  assert.equal(paid.qrCode, null);
  assert.equal((await call(own, start)).status, 409);
  const listed = (await call("/payments")).body.payments.find(
    (p) => p.enrollmentId === student.body.id,
  );
  assert.equal(listed.status, "paid");
  await db
    .prepare(
      "UPDATE tuition_bills SET guestUntil='2000-01-01' WHERE enrollmentId=?",
    )
    .run(guest.body.id);
  assert.equal((await call(path, undefined, session)).status, 404);

  await call("/auth/login", {
    email: "admin@vinhenglish.vn",
    password: "Admin@123456",
  });
  assert.equal((await call(own, start)).status, 404);
  const adminRegistration = (await call("/enrollments", form)).body;
  const adminFee = await call(
    "/enrollments/" + adminRegistration.id + "/checkout",
    start,
  );
  assert.equal(adminFee.body.qrCode, gateway.createFields.qrCode);
  assert.equal(
    (
      await call(
        "/admin/enrollments/" + student.body.id,
        { status: "confirmed" },
        true,
        "PATCH",
      )
    ).status,
    200,
  );
  assert.equal(
    (await call("/admin/payments")).body.payments.find(
      (p) => p.enrollmentId === student.body.id,
    ).status,
    "paid",
  );
});

test("payOS checkout uses frozen amount, ignores forged browser status, checks signed data and applies repeated callbacks once", async (t) => {
  const { gateway, db, id, call, current, start, notify } = await fixture(t);
  const bill = await current();
  assert.equal(bill.status, "unpaid");
  assert.equal(
    (await call("/payments", { enrollmentId: id, provider: "demo" })).status,
    409,
  );
  const created = await start();
  assert.equal(created.status, 200);
  const { orderCode } = created.body;
  assert.equal(created.body.qrCode, gateway.createFields.qrCode);
  assert.equal(
    created.body.qrExpiresAt,
    new Date(gateway.requests[0].expiredAt * 1000).toISOString(),
  );
  const { amount, description, returnUrl, cancelUrl, signature } =
    gateway.requests[0];
  assert.equal(amount, bill.amount);
  assert.match(description, /^[0-9A-Z]{1,9}$/);
  assert.equal(Number.parseInt(description, 36), orderCode);
  assert.equal(
    signature,
    sign({ amount, description, orderCode, returnUrl, cancelUrl }),
  );
  assert.equal(
    returnUrl,
    env.PAYMENT_PUBLIC_URL + "/hoc-vien?tab=payments&enrollment=" + id,
  );
  assert.equal((await start()).body.orderCode, orderCode);
  assert.equal(gateway.requests.length, 1);
  assert.equal(
    (await call("/payments/" + orderCode + "/demo", { result: "paid" })).status,
    404,
  );
  assert.equal(
    (await call("/payments", { enrollmentId: id, provider: "manual" })).status,
    409,
  );
  const event = gateway.notification;
  const good = envelope(event);
  assert.equal((await notify({ ...good, signature: "fake" })).status, 400);
  assert.equal(
    (await notify({ ...good, data: { ...event, amount: 1 } })).status,
    400,
  );
  assert.equal(
    (await notify(envelope({ ...event, orderCode: 123 }))).status,
    200,
  );
  assert.equal((await notify(envelope({ ...event, code: "01" }))).status, 200);
  assert.equal(
    (await notify(envelope({ ...event, paymentLinkId: "otherid1" }))).status,
    400,
  );
  assert.equal(
    (await notify(envelope({ ...event, currency: "USD" }))).status,
    400,
  );
  assert.equal(
    (await call("/payments?status=PAID")).body.payments[0].status,
    "pending",
  );
  assert.equal((await notify(envelope({ ...event, amount: 100 }))).status, 200);
  const review = await current();
  assert.equal(review.status, "review");
  assert.equal(review.qrCode, null);
  assert.equal(review.qrExpiresAt, null);
  const results = await Promise.all([notify(good), notify(good)]);
  assert.deepEqual(
    results.map((r) => r.status),
    [200, 200],
  );
  const receipt = await current();
  assert.equal(receipt.status, "paid");
  assert.equal(receipt.reference, event.reference);
  assert.equal(receipt.checkoutUrl, null);
  assert.equal(receipt.qrCode, null);
  assert.equal(receipt.qrExpiresAt, null);
  assert.equal(receipt.history[0].qrCode, null);
  assert.equal(receipt.history.length, 1);
  assert.equal(
    (
      await db
        .prepare(
          "SELECT COUNT(*) AS n FROM audit_logs WHERE action='payos-paid'",
        )
        .get()
    ).n,
    1,
  );
  assert.equal((await start()).status, 409);
  assert.doesNotMatch(
    JSON.stringify(receipt),
    /test-only-checksum|fake-key|test-client/,
  );
});

test("signed status recovers a lost checkout response, expiry and a missed webhook, refusing invalid signatures", async (t) => {
  const { gateway, call, current, start } = await fixture(t);
  gateway.timeout = true;
  const first = await start();
  assert.equal(first.status, 200);
  assert.equal(first.body.qrCode, null);
  assert.equal(first.body.qrExpiresAt, null);
  assert.equal(
    first.body.checkoutUrl,
    "https://pay.payos.vn/web/" + gateway.notification.paymentLinkId,
  );
  gateway.status = "EXPIRED";
  const sync = (code) => call("/payments/" + code + "/sync", {});
  assert.equal((await sync(first.body.orderCode)).body.status, "cancelled");
  gateway.timeout = false;
  gateway.status = "PENDING";
  const second = await start();
  assert.notEqual(second.body.orderCode, first.body.orderCode);
  gateway.status = "PAID";
  gateway.invalid = true;
  const denied = await sync(second.body.orderCode);
  assert.equal(denied.status, 502);
  assert.equal((await current()).status, "pending");
  gateway.invalid = false;
  assert.equal((await sync(second.body.orderCode)).body.status, "paid");
  assert.equal((await current()).history.length, 2);
});

test("signed payOS QR survives refresh and sync until its actual expiry without changing order state", async (t) => {
  const { gateway, db, call, current, start } = await fixture(t);
  const deadline = Math.floor(Date.now() / 1000) + 600;
  gateway.createFields.expiredAt = deadline;
  const { body } = await start();
  const { orderCode, checkoutUrl } = body;
  const synced = await call("/payments/" + orderCode + "/sync", {});
  for (const order of [
    body,
    synced.body,
    await current(),
    (await start()).body,
  ]) {
    assert.equal(order.qrCode, gateway.createFields.qrCode);
    assert.equal(order.qrExpiresAt, new Date(deadline * 1000).toISOString());
    assert.equal(order.checkoutUrl, checkoutUrl);
  }
  assert.equal(gateway.requests.length, 1);
  const past = new Date(Date.now() - 1000).toISOString();
  await db
    .prepare("UPDATE payments SET qrExpiresAt=? WHERE orderCode=?")
    .run(past, orderCode);
  const expired = await current();
  assert.equal(expired.status, "pending");
  assert.equal(expired.qrCode, null);
  assert.equal(expired.qrExpiresAt, past);
  assert.equal(expired.history[0].qrCode, null);
  gateway.status = "EXPIRED";
  assert.equal(
    (await call("/payments/" + orderCode + "/sync", {})).body.status,
    "cancelled",
  );
});

test("checkout falls back to payOS without publishing an unverified or unusable QR", async (t) => {
  const { gateway, call, current, start } = await fixture(t);
  gateway.invalid = true;
  assert.equal((await start()).status, 502);
  assert.equal((await current()).qrCode, null);
  gateway.invalid = false;
  for (const fields of [{}, { qrCode: " " }, { qrCode: "あ".repeat(700) }]) {
    gateway.createFields = fields;
    const { body } = await start();
    assert.equal(
      body.checkoutUrl,
      "https://pay.payos.vn/web/" + gateway.notification.paymentLinkId,
    );
    assert.equal(body.qrCode, null);
    assert.equal((await current()).qrCode, null);
    gateway.status = "EXPIRED";
    await call("/payments/" + body.orderCode + "/sync", {});
    gateway.status = "PENDING";
  }
});
