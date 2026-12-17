import { PayOS } from "@payos/node";
import { z } from "zod";

const bankDetails = z.object({
  name: z.string().trim().min(2).max(100),
  account: z
    .string()
    .trim()
    .regex(/^[A-Za-z0-9]{4,34}$/),
  owner: z.string().trim().min(2).max(120),
});
const credentials = z.object({
  clientId: z.string().trim().min(1),
  apiKey: z.string().trim().min(1),
  checksumKey: z.string().trim().min(1),
  origin: z
    .url({ protocol: /^https$/ })
    .refine((value) => {
      const url = new URL(value);
      return (
        !url.username &&
        !url.password &&
        url.pathname === "/" &&
        !url.search &&
        !url.hash
      );
    })
    .transform((value) => new URL(value).origin),
});

// Real payments require explicit opt-in, never a demo server with public test accounts.
// Missing credentials leave the rest of the website online without taking payment.
export function paymentConfig(env, { demo, databaseUrl, fetch } = {}) {
  const disabled = { mode: "off" };
  const sandbox =
    demo &&
    env.NODE_ENV !== "production" &&
    !env.RENDER &&
    (!databaseUrl || env.NODE_ENV === "test" || env.TEST_DATABASE_URL);
  const mode = env.PAYMENT_MODE?.trim() || (sandbox ? "demo" : "off");
  if (mode === "off") return disabled;
  if (mode === "demo") return sandbox ? { mode } : disabled;
  if (demo || !["payos", "manual", "both"].includes(mode)) return disabled;

  const config = { mode };
  if (mode !== "payos") {
    const bank = bankDetails.safeParse({
      name: env.PAYMENT_BANK_NAME,
      account: env.PAYMENT_BANK_ACCOUNT,
      owner: env.PAYMENT_BANK_OWNER,
    });
    if (!bank.success) {
      console.warn("Đã tắt thu học phí. Kiểm tra các biến PAYMENT_BANK_*.");
      return disabled;
    }
    config.bank = bank.data;
  }
  if (mode !== "manual") {
    const keys = credentials.safeParse({
      clientId: env.PAYOS_CLIENT_ID,
      apiKey: env.PAYOS_API_KEY,
      checksumKey: env.PAYOS_CHECKSUM_KEY,
      origin: env.PAYMENT_PUBLIC_URL,
    });
    if (!keys.success) {
      console.warn(
        "Đã tắt thu học phí. Kiểm tra PAYMENT_PUBLIC_URL và các biến PAYOS_*.",
      );
      return disabled;
    }
    const { origin, ...options } = keys.data;
    config.origin = origin;
    config.payos = new PayOS({
      ...options,
      timeout: 10000,
      maxRetries: 0,
      logLevel: "off",
      ...(fetch && { fetch }),
    });
  }
  return config;
}
