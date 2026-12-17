import { synchronize } from "./payos.js";

const scans = new WeakMap();

// Called in the background from the catalog. A local deadline only triggers a
// status lookup. Only synchronize may cancel or settle a verified payment.
export async function reconcileExpiredCheckouts(db, config) {
  if (!config.payos) return;
  const now = Date.now();
  const state = scans.get(db) ?? { next: 0, cursor: 0 };
  if (now < state.next) return;
  state.next = Infinity;
  scans.set(db, state);
  try {
    // A missed create response leaves no expiry. Check such orders after the
    // requested 30 minutes. Rotate past unavailable orders to avoid starvation.
    const orders = await db
      .prepare(
        `SELECT p.id, p.orderCode, p.amount, p.linkId
         FROM payments p JOIN enrollments e ON e.id=p.enrollmentId
         WHERE e.status='pending' AND p.status='pending'
           AND p.provider='payos' AND p.isDemo=0
           AND (p.qrExpiresAt<=? OR (p.qrExpiresAt IS NULL AND p.createdAt<=?))
         ORDER BY CASE WHEN p.id>? THEN 0 ELSE 1 END, p.id LIMIT 5`,
      )
      .all(
        new Date(now).toISOString(),
        new Date(now - 30 * 60_000).toISOString(),
        state.cursor,
      );
    state.cursor = orders.at(-1)?.id ?? 0;
    // No DB lock is held during network requests. A failed lookup leaves its
    // seat reserved for the next pass and does not suppress other lookups.
    await Promise.allSettled(
      orders.map((order) => synchronize(db, config, order)),
    );
  } finally {
    state.next = now + 60_000;
  }
}
