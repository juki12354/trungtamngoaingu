import { createApp } from "../server/app.js";
import { snapshotTuition } from "../server/tuition.js";

// Isolated preview. Ignore all user database, bank and gateway settings.
if (process.env.NODE_ENV === "production" || process.env.RENDER) {
  throw new Error("Bản thử thanh toán chỉ chạy trên máy cá nhân.");
}
const app = await createApp({
  dbPath: ":memory:",
  demo: true,
  payments: { mode: "demo" },
  chat: { apiKey: "" },
});
const db = app.locals.db;
await db.transaction(async () => {
  const student = await db
    .prepare("SELECT * FROM users WHERE role='student'")
    .get();
  const sample = await db
    .prepare("SELECT id, classId FROM enrollments WHERE userId=?")
    .get(student.id);
  await snapshotTuition(db, sample.id);
  const cls = await db
    .prepare(
      "SELECT c.id FROM classes c JOIN courses co ON c.courseId=co.id WHERE c.id!=? AND co.language='ja' AND c.status!='cancelled' ORDER BY c.startDate DESC LIMIT 1",
    )
    .get(sample.classId);
  const result = await db
    .prepare(
      "INSERT INTO enrollments(userId,classId,name,email,phone,status) VALUES(?,?,?,?,?,'confirmed')",
    )
    .run(student.id, cls.id, student.name, student.email, student.phone);
  await snapshotTuition(db, Number(result.lastInsertRowid));
});
const server = app.listen(3015, "127.0.0.1", () => {
  console.log(
    "Thử hai cách đóng học phí tại http://127.0.0.1:3015/hoc-vien?tab=payments",
  );
  console.log(
    "Xem tài khoản mẫu ở trang đăng nhập. Dữ liệu thử sẽ mất khi dừng bằng Ctrl+C.",
  );
});
for (const signal of ["SIGINT", "SIGTERM"]) {
  process.once(signal, () => server.close(() => db.close()));
}
