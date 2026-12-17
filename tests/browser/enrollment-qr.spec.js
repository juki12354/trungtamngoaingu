import { test, expect } from "@playwright/test";

test("a mobile guest sees their QR immediately after enrollment and can check the same order after a reload", async ({
  page,
}) => {
  const orderCode = 1234567890126;
  const actions = [];
  const enrollments = [];
  let fee = {
    enrollmentId: 700,
    enrollmentStatus: "pending",
    className: "TRIAL-01",
    courseName: "Lớp trải nghiệm",
    amount: 1000,
    status: "pending",
    provider: "payos",
    orderCode,
    qrCode: "000201-TEST-ONLY-NO-PAYMENT",
    qrExpiresAt: new Date(Date.now() + 30 * 60_000).toISOString(),
    checkoutUrl: "https://pay.payos.vn/web/guest-test-only",
    canPay: false,
  };
  // No guest record, order or payment is created outside the intercepted API.
  await page.route("https://pay.payos.vn/**", (route) => route.abort());
  await page.route("**/api/enrollments", (route) => {
    expect(route.request().method()).toBe("POST");
    enrollments.push(route.request().postDataJSON());
    return route.fulfill({
      status: 201,
      json: { id: fee.enrollmentId, showCheckout: true },
    });
  });
  await page.route("**/api/enrollments/700/checkout", (route) => {
    if (route.request().method() === "POST") {
      const data = route.request().postDataJSON();
      actions.push(data);
      if (data.action === "sync") {
        fee = {
          ...fee,
          status: "paid",
          reference: "TEST-GUEST",
          paidAt: new Date().toISOString(),
          qrCode: null,
          qrExpiresAt: null,
          checkoutUrl: null,
        };
      }
    }
    return route.fulfill({ json: fee });
  });

  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto("/dang-ky");
  await page.getByLabel("Họ và tên *").fill("Học viên trải nghiệm");
  await page.getByLabel("Số điện thoại *").fill("0981234567");
  await page
    .getByLabel("Email *", { exact: true })
    .fill("guest-qr@example.com");
  const [classId] = await page
    .getByLabel("Lớp, ca học và cơ sở *")
    .selectOption({ index: 1 });
  await page.getByRole("checkbox").check();
  await page.getByRole("button", { name: "Gửi đăng ký khóa học" }).click();
  await expect(page).toHaveURL("/dang-ky?checkout=700");
  await expect(
    page.getByRole("heading", { name: "Đăng ký thành công!" }),
  ).toBeVisible();
  const qr = page.getByRole("img", {
    name: "Mã QR payOS cho đơn " + orderCode,
  });
  await expect(qr).toBeVisible();
  await expect(page.locator(".payos-amount")).toHaveText(/1\.000\s*₫/);
  expect(
    await page.evaluate(
      () => document.documentElement.scrollWidth <= window.innerWidth + 1,
    ),
  ).toBe(true);
  await page.reload();
  await expect(qr).toBeVisible();
  expect(enrollments).toHaveLength(1);
  expect(enrollments[0].classId).toBe(Number(classId));
  expect(actions).toEqual([{ action: "start" }]);
  await page.getByRole("button", { name: "Kiểm tra giao dịch" }).click();
  await expect(page.getByText("Đã thanh toán")).toBeVisible();
  await expect(qr).toHaveCount(0);
  await expect(page.getByRole("link", { name: "Mở trang payOS" })).toHaveCount(
    0,
  );
  expect(actions).toEqual([{ action: "start" }, { action: "sync", orderCode }]);
});
