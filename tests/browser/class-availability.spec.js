import { test, expect } from "@playwright/test";

const classLabel = "Lớp, ca học và cơ sở *";
const submitLabel = "Gửi đăng ký khóa học";

async function availableCatalog(request) {
  const response = await request.get("/api/catalog");
  expect(response.ok()).toBe(true);
  const catalog = await response.json();
  const available = catalog.classes.find(
    (cls) =>
      cls.courseId !== catalog.courses[0].id &&
      cls.effectiveStatus === "enrolling" &&
      cls.enrolled < cls.capacity,
  );
  expect(available).toBeTruthy();
  return { catalog, available };
}

async function fillRegistration(page, email) {
  await page.getByLabel("Họ và tên *").fill("Học viên kiểm tra lớp");
  await page.getByLabel("Số điện thoại *").fill("0981234567");
  await page.getByLabel("Email *", { exact: true }).fill(email);
  await page.getByRole("checkbox").check();
}

for (const status of ["ongoing", "completed", "cancelled", "full"]) {
  test(`an unavailable ${status} class link keeps its course and requires a valid class before registration`, async ({
    page,
    request,
  }) => {
    const { catalog, available } = await availableCatalog(request);
    const unavailable = {
      ...available,
      id: Math.max(...catalog.classes.map((cls) => cls.id)) + 1,
      name: "LOP-LIEN-KET-CU",
      effectiveStatus: status === "full" ? "enrolling" : status,
      enrolled: status === "full" ? available.capacity : 0,
    };
    await page.route("**/api/catalog", (route) =>
      route.fulfill({
        json: { ...catalog, classes: [...catalog.classes, unavailable] },
      }),
    );
    const submissions = [];
    page.on("request", (req) => {
      if (
        new URL(req.url()).pathname === "/api/enrollments" &&
        req.method() === "POST"
      )
        submissions.push(req.postDataJSON());
    });
    const errors = [];
    page.on("pageerror", (error) => errors.push(error.message));
    await page.goto(`/dang-ky?class=${unavailable.id}`);
    await expect(
      page.getByRole("combobox", { name: "Khóa học *", exact: true }),
    ).toHaveValue(String(available.courseId));
    await expect(page.getByLabel(classLabel)).toHaveValue("");
    await expect(
      page.getByText(
        "Lớp từ liên kết không còn nhận đăng ký hoặc đã đủ chỗ. Vui lòng chọn lớp khác đang mở.",
      ),
    ).toBeVisible();
    await expect(
      page.getByRole("button", { name: submitLabel }),
    ).toBeDisabled();
    await fillRegistration(
      page,
      `availability-${status}-${Date.now()}@example.com`,
    );
    await page.getByLabel("Email *", { exact: true }).press("Enter");
    expect(submissions).toHaveLength(0);
    await page.getByLabel(classLabel).selectOption(String(available.id));
    const selected = page.getByLabel(classLabel).locator("option:checked");
    await expect(selected).toContainText("Khai giảng");
    await expect(selected).toContainText(
      `Còn ${available.capacity - available.enrolled} chỗ`,
    );
    await expect(page.getByRole("button", { name: submitLabel })).toBeEnabled();
    await page.getByRole("button", { name: submitLabel }).click();
    await expect(
      page.getByRole("heading", { name: "Đăng ký thành công!" }),
    ).toBeVisible();
    expect(submissions).toHaveLength(1);
    expect(submissions[0].classId).toBe(available.id);
    expect(errors).toEqual([]);
  });
}

test("a course without any registerable class disables class selection and submission", async ({
  page,
  request,
}) => {
  const { catalog, available } = await availableCatalog(request);
  await page.route("**/api/catalog", (route) =>
    route.fulfill({
      json: {
        ...catalog,
        classes: catalog.classes.map((cls) =>
          cls.courseId === available.courseId
            ? { ...cls, effectiveStatus: "enrolling", enrolled: cls.capacity }
            : cls,
        ),
      },
    }),
  );
  await page.goto(`/dang-ky?course=${available.courseId}`);
  await expect(page.getByLabel(classLabel)).toBeDisabled();
  await expect(page.getByLabel(classLabel)).toHaveValue("");
  await expect(page.getByRole("button", { name: submitLabel })).toBeDisabled();
  await expect(
    page.getByText("Chưa có lớp còn nhận đăng ký cho khóa này."),
  ).toBeVisible();
  await expect(
    page.getByRole("link", { name: "Liên hệ tư vấn", exact: true }),
  ).toBeVisible();
});

test("a rejected registration refreshes choices and waits for a new selection", async ({
  page,
  request,
}) => {
  const { catalog, available } = await availableCatalog(request);
  const replacement = {
    ...available,
    id: Math.max(...catalog.classes.map((cls) => cls.id)) + 1,
    name: "LOP-MOI-SAULAMMOI",
  };
  let catalogRequests = 0;
  await page.route("**/api/catalog", (route) => {
    catalogRequests += 1;
    return route.fulfill({
      json: {
        ...catalog,
        classes:
          catalogRequests === 1
            ? [available]
            : [{ ...available, effectiveStatus: "ongoing" }, replacement],
      },
    });
  });
  let submissions = 0;
  await page.route("**/api/enrollments", (route) => {
    submissions += 1;
    return route.fulfill({
      status: 409,
      json: {
        error: { message: "Lớp vừa đóng đăng ký. Vui lòng chọn lớp khác." },
      },
    });
  });
  await page.goto(`/dang-ky?class=${available.id}`);
  await fillRegistration(
    page,
    `availability-refresh-${Date.now()}@example.com`,
  );
  await page.getByRole("button", { name: submitLabel }).click();
  await expect(page.getByRole("alert")).toContainText("Lớp vừa đóng đăng ký.");
  await expect(page.getByLabel(classLabel)).toHaveValue("");
  await expect(page.getByLabel(classLabel).locator("option")).toContainText([
    "Chọn lớp học",
    replacement.name,
  ]);
  await expect(page.getByRole("button", { name: submitLabel })).toBeDisabled();
  expect(catalogRequests).toBe(2);
  expect(submissions).toBe(1);
});

test("schedule and course detail show registerable classes before older closed classes", async ({
  page,
  request,
}) => {
  const { catalog, available } = await availableCatalog(request);
  const closed = {
    ...available,
    id: Math.max(...catalog.classes.map((cls) => cls.id)) + 1,
    name: "LOP-CU-DA-DONG",
    status: "completed",
    effectiveStatus: "completed",
    startDate: "2000-01-01",
    endDate: "2000-02-01",
  };
  await page.route("**/api/catalog", (route) =>
    route.fulfill({ json: { ...catalog, classes: [closed, available] } }),
  );
  for (const path of [
    `/lich-khai-giang?course=${available.courseId}`,
    `/khoa-hoc/${available.courseId}`,
  ]) {
    await page.goto(path);
    const rows = page.locator("tbody tr");
    await expect(rows).toHaveCount(2);
    await expect(rows.first()).toContainText(available.name);
    await expect(
      rows.first().getByRole("link", { name: "Đăng ký", exact: true }),
    ).toHaveAttribute("href", `/dang-ky?class=${available.id}`);
    await expect(rows.nth(1)).toContainText(closed.name);
    await expect(rows.nth(1)).toContainText("Đã đóng");
  }
});
