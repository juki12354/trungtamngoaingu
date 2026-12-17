import { randomUUID } from "node:crypto";
import { test, expect } from "@playwright/test";

const button = (scope, name) =>
  scope.getByRole("button", { name, exact: true });

test("admin can find the bank and payOS setup steps when live payments are off", async ({
  page,
}) => {
  const auth = await page.request.post("/api/auth/login", {
    data: { email: "admin@vinhenglish.vn", password: "Admin@123456" },
  });
  expect(auth.status()).toBe(200);
  await page.route("**/api/admin/payments", (route) =>
    route.fulfill({ json: { mode: "off", payments: [] } }),
  );
  await page.setViewportSize({ width: 1366, height: 900 });
  await page.goto("/admin");
  await button(
    page.getByRole("navigation", { name: "Quản trị" }),
    "Học phí",
  ).click();
  const guide = page.locator(".au-payment-setup");
  await guide.locator("summary").click();
  await expect(guide).toContainText("PAYMENT_BANK_ACCOUNT");
  await expect(guide).toContainText("PAYOS_CHECKSUM_KEY");
  await expect(guide.locator(".au-webhook-url")).toHaveText(
    "https://vinh-english-center.onrender.com/api/payments/payos/webhook",
  );
  await page.setViewportSize({ width: 390, height: 844 });
  await expectMobileFit(page);
});

async function paymentFor(page, enrollmentId) {
  const response = await page.request.get("/api/payments");
  expect(response.status()).toBe(200);
  const { mode, payments } = await response.json();
  // Never initiate a real checkout or bank transfer from this test suite.
  expect(mode).toBe("demo");
  return payments.find((row) => row.enrollmentId === enrollmentId);
}

async function prepareTuition(page, admin) {
  const profile = {
    name: "Học viên học phí",
    email: `tuition-${randomUUID()}@example.com`,
    phone: "0901234567",
  };
  const signup = await page.request.post("/api/auth/register", {
    data: { ...profile, password: "TuitionStudent@1234" },
  });
  expect(signup.status()).toBe(201);
  const login = await admin.post("/api/auth/login", {
    data: { email: "admin@vinhenglish.vn", password: "Admin@123456" },
  });
  expect(login.status()).toBe(200);
  const catalog = await page.request.get("/api/catalog");
  const { classes, courses } = await catalog.json();
  const cls = classes.find(
    (item) =>
      item.effectiveStatus === "enrolling" &&
      item.enrolled < item.capacity &&
      courses.some(
        (course) => course.id === item.courseId && course.tuition > 0,
      ),
  );
  expect(cls, "An open class with a non-zero fee").toBeDefined();
  const { tuition } = courses.find((course) => course.id === cls.courseId);
  const registration = await page.request.post("/api/enrollments", {
    data: { ...profile, classId: cls.id },
  });
  expect(registration.status()).toBe(201);
  const { id } = await registration.json();
  expect(await paymentFor(page, id)).toBeUndefined();
  const approval = await admin.patch(`/api/admin/enrollments/${id}`, {
    data: { status: "confirmed" },
  });
  expect(approval.status()).toBe(200);
  expect(await paymentFor(page, id)).toMatchObject({
    amount: tuition,
    status: "unpaid",
    className: cls.name,
  });
  return { id, tuition, email: profile.email };
}

async function expectReceipt(page) {
  await expect(button(page, "In biên nhận")).toBeVisible();
  await expect(page.locator(".tuition-sheet")).toContainText("Đã thanh toán");
  await expect(button(page, "Thanh toán thử")).toHaveCount(0);
  await expect(button(page, "Chuyển khoản ngân hàng")).toHaveCount(0);
}

async function expectMobileFit(page) {
  expect(
    await page.evaluate(
      () => document.documentElement.scrollWidth <= window.innerWidth + 1,
    ),
  ).toBe(true);
}

test("payOS returns to the selected class and only a server-verified status grants a receipt", async ({
  page,
  request,
  baseURL,
}) => {
  const { id } = await prepareTuition(page, request);
  const initial = await paymentFor(page, id);
  const checkoutUrl = "https://pay.payos.vn/web/test-link-only";
  const orderCode = 1234567890123;
  const back =
    baseURL + "/hoc-vien?tab=payments&enrollment=" + id + "&status=PAID";
  let current = { ...initial, isDemo: false };
  let checks = 0;
  // Both the gateway and the API are intercepted. Never send a request to payOS.
  await page.route("https://pay.payos.vn/**", (route) =>
    route.fulfill({ status: 302, headers: { location: back } }),
  );
  await page.route("**/api/payments", (route) => {
    if (route.request().method() === "POST") {
      expect(route.request().postDataJSON()).toEqual({
        enrollmentId: id,
        provider: "payos",
      });
      current = {
        ...current,
        provider: "payos",
        checkoutUrl,
        orderCode,
        status: "pending",
        canPay: false,
      };
      return route.fulfill({ json: current });
    }
    return route.fulfill({ json: { mode: "both", payments: [current] } });
  });
  await page.route("**/api/payments/" + orderCode + "/sync", (route) => {
    if (++checks === 2)
      current = {
        ...current,
        status: "paid",
        reference: "PAYOS-TEST",
        paidAt: new Date().toISOString(),
      };
    return route.fulfill({ json: current });
  });
  await page.goto("/hoc-vien?tab=payments&enrollment=" + id);
  await button(page, "Thanh toán qua payOS").click();
  await expect(page).toHaveURL(back);
  await expect.poll(() => checks).toBe(1);
  await expect(button(page, "In biên nhận")).toHaveCount(0);
  await button(page, "Kiểm tra giao dịch").click();
  await expectReceipt(page);
  await expect(page.locator(".tuition-sheet")).toContainText("PAYOS-TEST");
  expect(checks).toBe(2);
});

test("a student can cancel a simulated checkout, retry and reopen the paid receipt", async ({
  page,
  request,
}) => {
  const { id, tuition } = await prepareTuition(page, request);
  await page.goto("/hoc-vien");
  await button(page.locator(".student-course"), "Xem học phí").click();
  await button(page, "Thanh toán thử").click();
  await expect(button(page, "Mô phỏng hủy")).toBeVisible();
  const first = await paymentFor(page, id);
  expect(first).toMatchObject({
    provider: "demo",
    isDemo: true,
    status: "pending",
  });
  await button(page, "Mô phỏng hủy").click();
  await expect(button(page, "Thanh toán thử")).toBeVisible();
  expect(await paymentFor(page, id)).toMatchObject({
    status: "cancelled",
    orderCode: first.orderCode,
  });
  await button(page, "Thanh toán thử").click();
  await button(page, "Mô phỏng thành công").click();
  await expectReceipt(page);
  await page.reload();
  await expectReceipt(page);
  const paid = await paymentFor(page, id);
  expect(paid).toMatchObject({ status: "paid", amount: tuition, isDemo: true });
  expect(paid.orderCode).not.toBe(first.orderCode);
  expect(paid.history).toHaveLength(2);
});

test("a mobile bank transfer stays pending until an admin reconciles it, then the student can view the receipt", async ({
  page,
  browser,
  baseURL,
}) => {
  const admin = await browser.newPage({
    baseURL,
    viewport: { width: 1440, height: 1000 },
  });
  try {
    const { id, tuition, email } = await prepareTuition(page, admin.request);
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto("/hoc-vien");
    await button(page, "Học phí").click();
    await button(page, "Xem học phí").click();
    await expect(page.locator(".chatbot")).toHaveCount(0);
    await button(page, "Chuyển khoản ngân hàng").click();
    await expect(button(page, "Đã chuyển khoản")).toBeVisible();
    await expectMobileFit(page);
    await button(page, "Đã chuyển khoản").click();
    const sheet = page.locator(".tuition-sheet");
    await expect(sheet).toContainText("Đang chờ trung tâm xác nhận");
    const pending = await paymentFor(page, id);
    expect(pending).toMatchObject({
      status: "pending",
      provider: "manual",
      isDemo: true,
      reportedAt: expect.any(String),
      paidAt: null,
    });
    // A forged checkout return must not grant a receipt.
    await page.goto(
      `/hoc-vien?tab=payments&enrollment=${id}&status=PAID&orderCode=${pending.orderCode}`,
    );
    await expect(sheet).toContainText("Đang chờ trung tâm xác nhận");
    await expect(button(page, "In biên nhận")).toHaveCount(0);

    await admin.goto("/admin");
    await button(
      admin.getByRole("navigation", { name: "Quản trị" }),
      "Học phí",
    ).click();
    await admin.getByLabel("Tìm học phí").fill(email);
    await button(admin, `Chi tiết học phí #${id}`).click();
    const dialog = admin.getByRole("dialog");
    await expect(dialog).toContainText(pending.transferNote);
    const reference = `TEST-${pending.orderCode}`;
    await dialog.getByLabel("Mã giao dịch ngân hàng").fill(reference);
    await dialog.getByLabel("Số tiền thực nhận (VND)").fill(String(tuition));
    await dialog.getByLabel("Tôi đã đối chiếu giao dịch").check();
    await button(dialog, "Xác nhận mô phỏng").click();
    await expect(dialog).not.toBeVisible();

    await button(page, "Làm mới").click();
    await expectReceipt(page);
    await expect(sheet).toContainText(reference);
    await expectMobileFit(page);
    await page.reload();
    await expectReceipt(page);
    expect(await paymentFor(page, id)).toMatchObject({
      status: "paid",
      orderCode: pending.orderCode,
      amount: tuition,
      reference,
      isDemo: true,
    });
  } finally {
    await admin.close();
  }
});
