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

const studentPassword = "TuitionStudent@1234";

async function preparePendingTuition(page, admin) {
  const profile = {
    name: "Học viên học phí",
    email: `tuition-${randomUUID()}@example.com`,
    phone: "0901234567",
  };
  const signup = await page.request.post("/api/auth/register", {
    data: { ...profile, password: studentPassword },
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
  return { id, tuition, email: profile.email, className: cls.name };
}

async function approveTuition(admin, id) {
  const approval = await admin.patch(`/api/admin/enrollments/${id}`, {
    data: { status: "confirmed" },
  });
  expect(approval.status()).toBe(200);
}

async function prepareTuition(page, admin) {
  const { id, tuition, email, className } = await preparePendingTuition(
    page,
    admin,
  );
  await approveTuition(admin, id);
  expect(await paymentFor(page, id)).toMatchObject({
    amount: tuition,
    status: "unpaid",
    className,
  });
  return { id, tuition, email };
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

test("the public tuition link returns students to their fees after login and refresh shows a newly approved class", async ({
  page,
  request,
}) => {
  const { id, email, className } = await preparePendingTuition(page, request);
  const logout = await page.request.post("/api/auth/logout", { data: {} });
  expect(logout.status()).toBe(200);

  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto("/");
  await page
    .locator(".topbar")
    .getByRole("link", { name: "Thanh toán học phí", exact: true })
    .click();
  await expect(page).toHaveURL(/\/dang-nhap\?next=/);
  await expect(
    page.getByRole("heading", { name: "Đăng nhập để xem học phí" }),
  ).toBeVisible();
  await page.getByLabel("Email", { exact: true }).fill(email);
  await page.getByLabel("Mật khẩu", { exact: true }).fill(studentPassword);
  await button(page, "Đăng nhập").click();
  await expect(page).toHaveURL("/hoc-vien?tab=payments");
  const refresh = button(page, "Làm mới học phí");
  await expect(refresh).toBeVisible();
  await expect(page.locator(".tuition-note")).toContainText(
    "1 đăng ký đang chờ duyệt",
  );
  await expect(button(page, "Xem học phí")).toHaveCount(0);

  await approveTuition(request, id);
  await refresh.click();
  await expect(button(page, "Xem học phí")).toBeVisible();
  await expect(page.locator(".tuition-row")).toContainText(className);
  await expect(page.locator(".tuition-note")).toHaveCount(0);
  await expectMobileFit(page);
});

test("the login prompt on registration keeps the selected class linked to the student", async ({
  page,
}) => {
  await page.goto("/dang-ky");
  const classes = page.getByLabel("Lớp, ca học và cơ sở *");
  const [classId] = await classes.selectOption({ index: 1 });
  await page
    .locator(".registration-grid")
    .getByRole("link", { name: "Đăng nhập", exact: true })
    .click();
  await button(page, "Đăng ký ngay").click();
  await page.getByLabel("Họ và tên", { exact: true }).fill("Học viên chọn lớp");
  await page.getByLabel("Số điện thoại", { exact: true }).fill("0981234567");
  await page
    .getByLabel("Email", { exact: true })
    .fill(`class-${randomUUID()}@example.com`);
  await page.getByLabel("Mật khẩu", { exact: true }).fill(studentPassword);
  await button(page, "Tạo tài khoản").click();
  await expect(page).toHaveURL("/dang-ky?class=" + classId);
  await expect(classes).toHaveValue(classId);
});

test("an admin opening the student tuition link goes directly to payment management", async ({
  page,
}) => {
  const auth = await page.request.post("/api/auth/login", {
    data: { email: "admin@vinhenglish.vn", password: "Admin@123456" },
  });
  expect(auth.status()).toBe(200);
  const studentRequests = [];
  page.on("request", (req) => {
    if (
      req.method() === "GET" &&
      new URL(req.url()).pathname === "/api/payments"
    )
      studentRequests.push(req.url());
  });
  await page.goto("/hoc-vien?tab=payments");
  await expect(page).toHaveURL("/admin?tab=payments");
  await expect(page.getByLabel("Tìm học phí")).toBeVisible();
  const menu = page.getByRole("navigation", { name: "Quản trị" });
  await button(menu, "Khóa học").click();
  await expect(page).toHaveURL("/admin");
  await expect(page.getByLabel("Ngôn ngữ quản lý")).toBeVisible();
  await button(menu, "Học phí").click();
  await expect(page).toHaveURL("/admin?tab=payments");
  await expect(page.getByLabel("Tìm học phí")).toBeVisible();
  expect(studentRequests).toEqual([]);
});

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
    return route.fulfill({ json: { mode: "payos", payments: [current] } });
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
  await page.goto("/");
  await page
    .getByRole("link", { name: "Thanh toán học phí", exact: true })
    .click();
  await button(page, "Xem và thanh toán").click();
  await expect(page).toHaveURL("/hoc-vien?tab=payments&enrollment=" + id);
  await expect(button(page, "Chuyển khoản ngân hàng")).toHaveCount(0);
  await button(page, "Thanh toán qua payOS").click();
  await expect(page).toHaveURL(back);
  await expect.poll(() => checks).toBe(1);
  await expect(button(page, "In biên nhận")).toHaveCount(0);
  await button(page, "Kiểm tra giao dịch").click();
  await expectReceipt(page);
  await expect(page.locator(".tuition-sheet")).toContainText("PAYOS-TEST");
  expect(checks).toBe(2);
});

test("payOS shows the inline QR on mobile and a webhook updates it to a receipt without a redirect or sync", async ({
  page,
  request,
}) => {
  const { id } = await prepareTuition(page, request);
  const initial = await paymentFor(page, id);
  const checkoutUrl = "https://pay.payos.vn/web/qr-test-only";
  const orderCode = 1234567890124;
  const qrExpiresAt = new Date(Date.now() + 30 * 60_000).toISOString();
  let current = {
    ...initial,
    enrollmentStatus: "pending",
    amount: 1000,
    isDemo: false,
  };
  let starts = 0;
  const unexpected = [];
  await page.route(
    /https:\/\/pay\.payos\.vn\/|\/api\/payments\/\d+\/sync$/,
    (route) => {
      unexpected.push(route.request().url());
      return route.abort();
    },
  );
  await page.route("**/api/payments", (route) => {
    if (route.request().method() === "POST") {
      starts++;
      expect(route.request().postDataJSON()).toEqual({
        enrollmentId: id,
        provider: "payos",
      });
      current = {
        ...current,
        provider: "payos",
        status: "pending",
        canPay: false,
        checkoutUrl,
        orderCode,
        qrCode: "000201-TEST-ONLY-NO-PAYMENT",
        qrExpiresAt,
      };
      return route.fulfill({ json: current });
    }
    return route.fulfill({ json: { mode: "both", payments: [current] } });
  });
  await page.setViewportSize({ width: 390, height: 844 });
  const url = "/hoc-vien?tab=payments&enrollment=" + id;
  await page.goto(url);
  await expect(button(page, "Chuyển khoản ngân hàng")).toHaveCount(0);
  await button(page, "Thanh toán qua payOS").click();
  const qr = page.getByRole("img", {
    name: "Mã QR payOS cho đơn " + orderCode,
  });
  await expect(qr).toBeVisible();
  await expect(page).toHaveURL(url);
  await expect(page.locator(".payos-amount")).toHaveText(/1\.000\s*₫/);
  await expect(page.locator(".payos-qr time")).toHaveAttribute(
    "datetime",
    qrExpiresAt,
  );
  await expect(
    page.getByRole("link", { name: "Mở trang payOS" }),
  ).toHaveAttribute("href", checkoutUrl);
  await expectMobileFit(page);
  await page.reload();
  await expect(qr).toBeVisible();
  current = {
    ...current,
    status: "paid",
    paidAt: new Date().toISOString(),
    reference: "WEBHOOK-TEST",
    qrCode: null,
    qrExpiresAt: null,
    checkoutUrl: null,
  };
  await expect(button(page, "In biên nhận")).toBeVisible({ timeout: 12_000 });
  await expectReceipt(page);
  await expect(page.locator(".tuition-sheet")).toContainText("WEBHOOK-TEST");
  await expect(page.locator(".tuition-sheet")).toContainText(
    "Đăng ký lớp đang chờ duyệt",
  );
  await expect(qr).toHaveCount(0);
  expect(starts).toBe(1);
  expect(unexpected).toEqual([]);
});

test("an expired QR disappears and a manual check reconciles the same order before retry", async ({
  page,
  request,
}) => {
  const { id } = await prepareTuition(page, request);
  const orderCode = 1234567890125;
  await page.clock.install();
  let current = {
    ...(await paymentFor(page, id)),
    provider: "payos",
    status: "pending",
    isDemo: false,
    canPay: false,
    orderCode,
    checkoutUrl: "https://pay.payos.vn@invalid.example/web/qr-test-only",
    qrCode: "000201-TEST-ONLY-NO-PAYMENT",
    qrExpiresAt: new Date(Date.now() + 60_000).toISOString(),
  };
  let checks = 0;
  await page.route("**/api/payments", (route) => {
    expect(route.request().method()).toBe("GET");
    return route.fulfill({ json: { mode: "payos", payments: [current] } });
  });
  await page.route("**/api/payments/" + orderCode + "/sync", (route) => {
    checks++;
    current = {
      ...current,
      status: "cancelled",
      canPay: true,
      qrCode: null,
      qrExpiresAt: null,
      checkoutUrl: null,
    };
    return route.fulfill({ json: current });
  });
  await page.goto("/hoc-vien?tab=payments&enrollment=" + id);
  const qr = page.getByRole("img", { name: /Mã QR payOS/ });
  await expect(qr).toBeVisible();
  await expect(page.getByRole("link", { name: "Mở trang payOS" })).toHaveCount(
    0,
  );
  await page.clock.fastForward(65_000);
  await expect(page.getByText("Mã QR đã hết hạn")).toBeVisible();
  await expect(qr).toHaveCount(0);
  expect(checks).toBe(0);
  await button(page, "Kiểm tra giao dịch").click();
  await expect(button(page, "Thanh toán qua payOS")).toBeVisible();
  expect(checks).toBe(1);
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
