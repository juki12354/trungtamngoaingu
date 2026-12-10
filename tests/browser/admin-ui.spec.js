import { test, expect } from "@playwright/test";

async function loginAdmin(page) {
  await page.goto("/dang-nhap");
  await page.getByLabel("Email", { exact: true }).fill("admin@vinhenglish.vn");
  await page.getByLabel("Mật khẩu", { exact: true }).fill("Admin@123456");
  await page.getByRole("button", { name: "Đăng nhập", exact: true }).click();
  await expect(page).toHaveURL(/\/admin$/);
}

async function expectNoPageOverflow(page) {
  expect(
    await page.evaluate(
      () => document.documentElement.scrollWidth <= innerWidth + 1,
    ),
  ).toBe(true);
}

test("standalone admin shell supports search, compact navigation, reporting and logout", async ({
  page,
}) => {
  const errors = [];
  page.on("pageerror", (error) => errors.push(error.message));
  await page.setViewportSize({ width: 1440, height: 1000 });
  await loginAdmin(page);

  await expect(page.locator(".admin-shell")).toBeVisible();
  await expect(page.locator(".admin-topbar")).toBeVisible();
  await expect(page.locator(".admin-content")).toBeVisible();
  await expect(page.locator(".topbar, .header, #root > footer")).toHaveCount(0);
  await expect(page.locator("#root footer")).toHaveCount(0);
  for (const path of ["/admin/", "/ADMIN"]) {
    await page.goto(path);
    await expect(page.locator(".admin-shell")).toBeVisible();
    await expect(page.locator(".topbar, .header, #root footer")).toHaveCount(0);
  }
  await page.keyboard.press("Tab");
  await expect(
    page.getByRole("link", { name: "Đến nội dung chính" }),
  ).toBeFocused();
  await page.keyboard.press("Enter");
  await expect(page.locator("#admin-content")).toBeFocused();
  const nav = page.getByRole("navigation", { name: "Quản trị", exact: true });
  await expect(nav).toBeVisible();

  const search = page.getByLabel("Tìm chức năng quản trị", { exact: true });
  await search.fill("giáo viên");
  await page
    .getByRole("button", { name: "Đi đến Giáo viên", exact: true })
    .click();
  await expect(
    page.getByRole("heading", { level: 1, name: "Giáo viên", exact: true }),
  ).toBeVisible();
  await expect(search).toHaveValue("");
  await search.fill("khóa học");
  await search.press("Enter");
  await expect(
    page.getByRole("heading", { level: 1, name: "Khóa học", exact: true }),
  ).toBeVisible();
  await expect(search).toHaveValue("");
  await search.fill("học viên");
  await search.press("Escape");
  await expect(search).toHaveValue("");
  await expect(
    page.getByRole("button", { name: "Đi đến Học viên", exact: true }),
  ).toHaveCount(0);

  const sidebar = page.locator(".admin-sidebar");
  const expandedWidth = (await sidebar.boundingBox()).width;
  await page
    .getByRole("button", { name: "Thu gọn menu quản trị", exact: true })
    .click();
  await expect(
    page.getByRole("button", { name: "Mở rộng menu quản trị", exact: true }),
  ).toBeVisible();
  await expect
    .poll(async () => (await sidebar.boundingBox()).width)
    .toBeLessThan(expandedWidth);
  await nav.getByRole("button", { name: "Học viên", exact: true }).click();
  await expect(
    page.getByRole("heading", { level: 1, name: "Học viên", exact: true }),
  ).toBeVisible();
  await nav.getByRole("button", { name: "Tổng quan", exact: true }).click();
  await expect(
    page.getByRole("heading", { level: 1, name: "Tổng quan", exact: true }),
  ).toBeVisible();

  const year = page.getByRole("combobox", { name: "Năm thống kê" });
  const selectedYear = Number(await year.inputValue());
  const previousYear = String(selectedYear - 1);
  const reportResponse = page.waitForResponse((response) => {
    const url = new URL(response.url());
    return (
      url.pathname === "/api/admin/reports" &&
      url.searchParams.get("from") === `${previousYear}-01-01` &&
      url.searchParams.get("to") === `${previousYear}-12-31`
    );
  });
  await year.selectOption(previousYear);
  const report = await reportResponse;
  expect(report.ok()).toBe(true);
  const reportData = await report.json();
  expect(reportData.monthly).toHaveLength(12);
  await expect(
    page.getByRole("img", {
      name: `Biểu đồ đăng ký theo tháng năm ${previousYear}`,
      exact: true,
    }),
  ).toBeVisible();
  if (reportData.monthly.every((month) => Number(month.total) === 0)) {
    await expect(
      page
        .getByText(`Chưa có đăng ký trong năm ${previousYear}.`, {
          exact: true,
        })
        .first(),
    ).toBeVisible();
  }
  const allRegistrations = page.getByRole("button", {
    name: "Tất cả đăng ký",
    exact: true,
  });
  const confirmed = page.getByRole("button", {
    name: "Đã xác nhận",
    exact: true,
  });
  await expect(allRegistrations).toHaveAttribute("aria-pressed", "true");
  await confirmed.click();
  await expect(confirmed).toHaveAttribute("aria-pressed", "true");
  await expect(allRegistrations).toHaveAttribute("aria-pressed", "false");
  await expect(
    page.getByRole("img", {
      name: `Biểu đồ đăng ký đã xác nhận theo tháng năm ${previousYear}`,
      exact: true,
    }),
  ).toBeVisible();
  if (reportData.monthly.every((month) => Number(month.confirmed) === 0)) {
    await expect(
      page.getByRole("img", {
        name: `Biểu đồ đăng ký đã xác nhận theo tháng năm ${previousYear}`,
        exact: true,
      }),
    ).toHaveAccessibleDescription(
      new RegExp(`^Chưa có đăng ký đã xác nhận trong năm ${previousYear}\\.`),
    );
  }
  await allRegistrations.click();
  await expect(allRegistrations).toHaveAttribute("aria-pressed", "true");
  await expectNoPageOverflow(page);

  const logout = page
    .locator(".admin-topbar")
    .getByRole("button", { name: "Đăng xuất", exact: true });
  await expect(logout).toBeVisible();
  const loggedOut = page.waitForResponse(
    (response) =>
      new URL(response.url()).pathname === "/api/auth/logout" &&
      response.request().method() === "POST",
  );
  await logout.click();
  expect((await loggedOut).status()).toBe(200);
  await expect(page).toHaveURL(/\/dang-nhap(?:\?|$)/);
  expect((await page.request.get("/api/admin/overview")).status()).toBe(401);
  expect(errors).toEqual([]);
});

test("mobile admin drawer closes on selection, backdrop and Escape while course editing remains usable", async ({
  page,
}) => {
  const errors = [];
  page.on("pageerror", (error) => errors.push(error.message));
  await page.setViewportSize({ width: 390, height: 844 });
  await loginAdmin(page);
  await expect(page.locator(".admin-shell")).toBeVisible();
  const recentTable = page.getByRole("region", {
    name: "Bảng đăng ký gần đây",
  });
  await expect(recentTable).toBeVisible();
  await recentTable.focus();
  await page.keyboard.press("ArrowRight");
  await expect
    .poll(() => recentTable.evaluate((node) => node.scrollLeft))
    .toBeGreaterThan(0);

  for (const width of [390, 320]) {
    await page.setViewportSize({ width, height: 844 });
    const open = page.getByRole("button", {
      name: "Mở menu quản trị",
      exact: true,
    });
    await expect(open).toBeVisible();
    await expect(
      page
        .locator(".admin-topbar")
        .getByRole("button", { name: "Đăng xuất", exact: true }),
    ).toBeVisible();
    await expect(page.locator(".admin-sidebar")).not.toBeVisible();
    await open.click();
    const nav = page.getByRole("navigation", { name: "Quản trị", exact: true });
    await expect(nav).toBeVisible();
    await nav.getByRole("button", { name: "Khóa học", exact: true }).click();
    await expect(
      page.getByRole("heading", { level: 1, name: "Khóa học", exact: true }),
    ).toBeVisible();
    await expect(page.locator(".admin-sidebar")).not.toBeVisible();
    await expect(page.locator("#admin-content")).toBeFocused();
    await open.click();
    await page.keyboard.press("Escape");
    await expect(page.locator(".admin-sidebar")).not.toBeVisible();
    await expect(open).toBeFocused();
    await open.click();
    const backdrop = page.getByRole("button", {
      name: "Đóng thanh điều hướng",
      exact: true,
    });
    const backdropBounds = await backdrop.boundingBox();
    await backdrop.click({
      position: { x: backdropBounds.width - 2, y: backdropBounds.height / 2 },
    });
    await expect(page.locator(".admin-sidebar")).not.toBeVisible();
    await expectNoPageOverflow(page);
  }

  const courseName = `Khóa học mobile ${Date.now()}`;
  await page.getByRole("button", { name: "Thêm mới", exact: true }).click();
  const dialog = page.getByRole("dialog");
  await expect(dialog).toBeVisible();
  const bounds = await dialog.boundingBox();
  expect(bounds.x).toBeGreaterThanOrEqual(0);
  expect(bounds.x + bounds.width).toBeLessThanOrEqual(321);
  await dialog.getByLabel("Tên khóa học *").fill(courseName);
  await dialog
    .getByLabel("Giới thiệu *")
    .fill("Khóa học kiểm tra biểu mẫu quản trị trên điện thoại.");
  await dialog
    .getByRole("button", { name: "Lưu thông tin", exact: true })
    .click();
  await expect(dialog).not.toBeVisible();
  await page
    .getByRole("textbox", { name: "Tìm khóa học", exact: true })
    .fill(courseName);
  await expect(
    page.getByRole("cell", { name: courseName, exact: true }),
  ).toBeVisible();
  await page.getByRole("button", { name: /^Sửa bản ghi/ }).click();
  const editedName = `${courseName} đã sửa`;
  await dialog.getByLabel("Tên khóa học *").fill(editedName);
  await dialog
    .getByRole("button", { name: "Lưu thông tin", exact: true })
    .click();
  await expect(dialog).not.toBeVisible();
  await expect(
    page.getByRole("cell", { name: editedName, exact: true }),
  ).toBeVisible();
  page.once("dialog", (confirmation) => confirmation.accept());
  await page.getByRole("button", { name: /^Xóa bản ghi/ }).click();
  await expect(
    page.getByText("Không có bản ghi phù hợp.", { exact: true }),
  ).toBeVisible();
  await expectNoPageOverflow(page);
  expect(errors).toEqual([]);
});

test("student sessions cannot open admin content or access administrative APIs", async ({
  page,
}) => {
  const response = await page.request.post("/api/auth/register", {
    data: {
      name: "Học viên kiểm tra phân quyền",
      email: `admin-guard-${Date.now()}@example.com`,
      phone: "0901234567",
      password: "StudentGuard@1234",
    },
  });
  expect(response.status()).toBe(201);
  await page.goto("/admin");
  await expect(
    page.getByRole("heading", {
      name: "Bạn không có quyền quản trị.",
      exact: true,
    }),
  ).toBeVisible();
  await expect(page.locator(".admin-shell")).toHaveCount(0);
  await expect(
    page.getByRole("navigation", { name: "Quản trị", exact: true }),
  ).toHaveCount(0);
  expect((await page.request.get("/api/admin/overview")).status()).toBe(403);
  expect((await page.request.get("/api/admin/reports")).status()).toBe(403);
});
