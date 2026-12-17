import { test, expect } from "@playwright/test";

test("a guest can reset the mobile trial and simulate both payment paths without contacting payment or admin APIs", async ({
  page,
}) => {
  const forbidden = [];
  await page.route(/\/api\/(?:payments|admin)(?:[/?]|$)/, (route) => {
    forbidden.push(route.request().url());
    return route.abort();
  });
  await page.setViewportSize({ width: 390, height: 844 });
  const button = (name) => page.getByRole("button", { name, exact: true });
  const sheet = page.locator(".tuition-sheet");
  const mobileFit = async () => {
    expect(
      await page.evaluate(
        () => document.documentElement.scrollWidth <= window.innerWidth + 1,
      ),
    ).toBe(true);
  };

  await page.goto("/thu-thanh-toan");
  await expect(button("Học viên")).toHaveAttribute("aria-pressed", "true");
  await expect(button("Xem học phí")).toHaveCount(2);
  await mobileFit();
  await button("Xem học phí").first().click();
  await expect(sheet).toContainText("IELTS");
  await button("Thanh toán thử").click();
  await button("Mô phỏng thành công").click();
  await expect(button("In biên nhận")).toBeVisible();
  await expect(sheet).toContainText("Đã thanh toán");

  await button("Làm lại").click();
  await expect(button("Xem học phí")).toHaveCount(2);
  await expect(button("Xem biên nhận")).toHaveCount(0);
  await button("Xem học phí").first().click();
  await button("Chuyển khoản ngân hàng").click();
  await button("Đã chuyển khoản").click();
  await expect(sheet).toContainText("Đang chờ trung tâm xác nhận");
  await expect(button("In biên nhận")).toHaveCount(0);
  await mobileFit();

  await button("Admin").click();
  await expect(button("Admin")).toHaveAttribute("aria-pressed", "true");
  await expect(button("Chi tiết học phí #1")).toBeVisible();
  await mobileFit();
  await button("Chi tiết học phí #1").click();
  const dialog = page.getByRole("dialog");
  await dialog.getByLabel("Mã giao dịch ngân hàng").fill("TEST-TRIAL-01");
  await dialog.getByLabel("Số tiền thực nhận (VND)").fill("3500000");
  await dialog.getByLabel("Tôi đã đối chiếu giao dịch").check();
  await button("Xác nhận mô phỏng").click();
  await expect(dialog).not.toBeVisible();

  await button("Học viên").click();
  await expect(button("Học viên")).toHaveAttribute("aria-pressed", "true");
  await expect(button("In biên nhận")).toBeVisible();
  await expect(sheet).toContainText("Đã thanh toán");
  await expect(sheet).toContainText("TEST-TRIAL-01");
  await mobileFit();
  expect(forbidden).toEqual([]);
});
