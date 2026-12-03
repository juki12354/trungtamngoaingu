import { test, expect } from "@playwright/test";

async function mockChat(page, handleChat, enabled = true) {
  await page.route("**/api/chat/status", (route) =>
    route.fulfill({ json: { enabled } }),
  );
  await page.route("**/api/chat", handleChat);
  await page.goto("/");
  await page.getByRole("button", { name: "Mở trợ lý tư vấn" }).click();
  const dialog = page.getByRole("dialog", { name: "Trợ lý Vinh" });
  await expect(dialog).toBeVisible();
  return dialog;
}

test("chat supports keyboard submission and sends prior successful turns for follow-up questions", async ({
  page,
}) => {
  const requests = [];
  const dialog = await mockChat(page, async (route) => {
    requests.push(route.request().postDataJSON());
    await route.fulfill({
      json: {
        reply:
          requests.length === 1
            ? "Bạn có thể bắt đầu với lớp tiếng Nhật N5."
            : "Hãy xem lịch khai giảng để chọn ca tối phù hợp.",
      },
    });
  });
  const input = dialog.getByLabel("Câu hỏi của bạn");
  await expect(input).toBeFocused();
  await input.fill("Tôi muốn học tiếng Nhật từ đầu");
  await input.press("Enter");
  await expect(
    dialog.getByText("Bạn có thể bắt đầu với lớp tiếng Nhật N5.", {
      exact: true,
    }),
  ).toBeVisible();
  await input.fill("Có lớp buổi tối không?");
  await dialog
    .getByRole("button", { name: "Gửi câu hỏi", exact: true })
    .click();
  await expect(
    dialog.getByText("Hãy xem lịch khai giảng để chọn ca tối phù hợp.", {
      exact: true,
    }),
  ).toBeVisible();
  expect(requests).toEqual([
    { message: "Tôi muốn học tiếng Nhật từ đầu", history: [] },
    {
      message: "Có lớp buổi tối không?",
      history: [
        { role: "user", text: "Tôi muốn học tiếng Nhật từ đầu" },
        { role: "model", text: "Bạn có thể bắt đầu với lớp tiếng Nhật N5." },
      ],
    },
  ]);
  await expect(dialog.locator(".chatbot-message-user")).toHaveCount(2);
  await expect(
    dialog.getByRole("link", { name: "Lịch khai giảng", exact: true }),
  ).toHaveAttribute("href", "/lich-khai-giang");
});

test("failed chat preserves the draft and retry succeeds without duplicated turns", async ({
  page,
}) => {
  const requests = [];
  const dialog = await mockChat(page, async (route) => {
    requests.push(route.request().postDataJSON());
    await route.fulfill(
      requests.length === 1
        ? {
            status: 429,
            json: { error: { message: "Trợ lý đang bận. Vui lòng thử lại." } },
          }
        : {
            json: {
              reply: "Bạn có thể đăng ký kiểm tra trình độ trước khi chọn lớp.",
            },
          },
    );
  });
  const input = dialog.getByLabel("Câu hỏi của bạn");
  await input.fill("Tôi chưa biết trình độ của mình");
  await dialog
    .getByRole("button", { name: "Gửi câu hỏi", exact: true })
    .click();
  await expect(dialog.getByRole("alert")).toContainText("Trợ lý đang bận");
  await expect(input).toHaveValue("Tôi chưa biết trình độ của mình");
  await expect(dialog.locator(".chatbot-message-user")).toHaveCount(0);
  await dialog.getByRole("button", { name: "Gửi lại câu hỏi" }).click();
  await expect(
    dialog.getByText(
      "Bạn có thể đăng ký kiểm tra trình độ trước khi chọn lớp.",
      { exact: true },
    ),
  ).toBeVisible();
  await expect(dialog.locator(".chatbot-message-user")).toHaveCount(1);
  await expect(input).toHaveValue("");
  expect(requests).toEqual([
    { message: "Tôi chưa biết trình độ của mình", history: [] },
    { message: "Tôi chưa biết trình độ của mình", history: [] },
  ]);
});

test("Escape restores launcher focus and resetting cancels an unfinished conversation", async ({
  page,
}) => {
  let release;
  let calls = 0;
  const dialog = await mockChat(page, async (route) => {
    calls++;
    if (calls === 1) {
      await new Promise((resolve) => {
        release = resolve;
      });
      await route
        .fulfill({ json: { reply: "Câu trả lời cũ phải bị bỏ qua." } })
        .catch(() => {});
    } else await route.fulfill({ json: { reply: "Bắt đầu tư vấn mới." } });
  });
  await page.keyboard.press("Escape");
  await expect(dialog).not.toBeVisible();
  const launcher = page.getByRole("button", { name: "Mở trợ lý tư vấn" });
  await expect(launcher).toBeFocused();
  await launcher.click();
  const input = dialog.getByLabel("Câu hỏi của bạn");
  await input.fill("Câu hỏi cũ");
  await input.press("Enter");
  await expect(
    dialog.getByText("Trợ lý đang soạn câu trả lời…", { exact: true }),
  ).toBeVisible();
  await expect(input).toBeDisabled();
  await dialog
    .getByRole("button", { name: "Bắt đầu cuộc trò chuyện mới" })
    .click();
  await expect(input).toBeEnabled();
  await expect(input).toHaveValue("");
  release();
  await input.fill("Cuộc trò chuyện mới");
  await input.press("Enter");
  await expect(
    dialog.getByText("Bắt đầu tư vấn mới.", { exact: true }),
  ).toBeVisible();
  await expect(
    dialog.getByText("Câu trả lời cũ phải bị bỏ qua.", { exact: true }),
  ).toHaveCount(0);
  await expect(dialog.locator(".chatbot-message-user")).toHaveCount(1);
});

test("unconfigured chatbot provides a consultation link and keeps sending disabled", async ({
  page,
}) => {
  let calls = 0;
  const dialog = await mockChat(
    page,
    async (route) => {
      calls++;
      await route.fulfill({ json: { reply: "Unexpected call" } });
    },
    false,
  );
  await expect(dialog.getByText(/Trợ lý hiện chưa sẵn sàng/)).toBeVisible();
  await expect(dialog.getByLabel("Câu hỏi của bạn")).toBeDisabled();
  await expect(
    dialog.getByRole("button", { name: "Gửi câu hỏi", exact: true }),
  ).toBeDisabled();
  await expect(
    dialog.getByRole("link", { name: "đăng ký tư vấn", exact: true }),
  ).toHaveAttribute("href", "/tu-van");
  expect(calls).toBe(0);
});

test("mobile chat fits a 320px screen, preserves Shift+Enter and renders provider text safely", async ({
  page,
}, testInfo) => {
  await page.setViewportSize({ width: 320, height: 740 });
  const reply =
    '<script>alert("unsafe")</script> Đây là câu trả lời dạng văn bản.';
  const dialog = await mockChat(page, (route) =>
    route.fulfill({ json: { reply } }),
  );
  const input = dialog.getByLabel("Câu hỏi của bạn");
  await input.fill("Tôi muốn học tiếng Hàn");
  await input.press("Shift+Enter");
  await input.press("a");
  await expect(input).toHaveValue("Tôi muốn học tiếng Hàn\na");
  await dialog
    .getByRole("button", { name: "Gửi câu hỏi", exact: true })
    .click();
  await expect(dialog.getByText(reply, { exact: true })).toBeVisible();
  await expect(dialog.locator("script")).toHaveCount(0);
  const box = await dialog.boundingBox();
  expect(box.x).toBeGreaterThanOrEqual(0);
  expect(box.x + box.width).toBeLessThanOrEqual(320);
  expect(box.y).toBeGreaterThanOrEqual(0);
  expect(box.y + box.height).toBeLessThanOrEqual(740);
  await page.screenshot({ path: testInfo.outputPath("chat-mobile.png") });
});

test("chat is hidden in placement tests, recruitment assessments and administration", async ({
  page,
}) => {
  for (const path of ["/kiem-tra", "/ung-tuyen", "/admin"]) {
    await page.goto(path);
    await expect(
      page.getByRole("button", { name: "Mở trợ lý tư vấn" }),
    ).toHaveCount(0);
  }
});
