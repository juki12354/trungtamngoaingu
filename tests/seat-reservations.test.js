import test from "node:test";
import assert from "node:assert/strict";
import { createApp } from "./helpers/app.js";
import { assertSeatAvailable, occupiedSeats } from "../server/domain.js";

test("pending payOS orders hold a seat until cancelled and are counted once on approval", async (t) => {
  const app = await createApp({ dbPath: ":memory:", demo: true });
  const db = app.locals.db;
  const server = app.listen(0, "127.0.0.1");
  await new Promise((resolve) => server.once("listening", resolve));
  t.after(async () => {
    await new Promise((resolve) => server.close(resolve));
    await db.close();
  });
  let cookie;
  async function api(path, method = "GET", body, status = 200) {
    const res = await fetch(
      `http://127.0.0.1:${server.address().port}/api${path}`,
      {
        method,
        headers: {
          "Content-Type": "application/json",
          ...(cookie && { Cookie: cookie }),
        },
        body: JSON.stringify(body),
      },
    );
    cookie = res.headers.get("set-cookie")?.split(";")[0] || cookie;
    const data = await res.json();
    assert.equal(res.status, status, `${path} ${JSON.stringify(data.error)}`);
    return data;
  }
  const { user } = await api("/auth/login", "POST", {
    email: "admin@vinhenglish.vn",
    password: "Admin@123456",
  });
  const { classes, courses } = await api("/catalog");
  const cls = classes.find(
    (c) =>
      c.effectiveStatus === "enrolling" &&
      !c.enrolled &&
      courses.some((course) => course.id === c.courseId && course.tuition > 0),
  );
  await api(`/admin/classes/${cls.id}`, "PATCH", { capacity: 2 });
  const form = {
    classId: cls.id,
    name: user.name,
    email: user.email,
    phone: "0901234567",
  };
  const { id } = await api("/enrollments", "POST", form, 201);
  const insert =
    db.prepare(`INSERT INTO enrollments (classId,name,email,phone,status)
    VALUES (?, 'Học viên', ?, '0912345678', ?)`);
  const other = await insert.run(cls.id, "other@example.com", "pending");
  await insert.run(cls.id, "confirmed@example.com", "confirmed");
  assert.equal(await occupiedSeats(db, cls.id), 1);
  await db
    .prepare(
      `INSERT INTO payments (enrollmentId,amount,orderCode,provider,isDemo,status,createdAt,qrExpiresAt)
      SELECT enrollmentId,amount,1234567890123,'payos',0,'pending','2000-01-01','2000-01-02'
      FROM tuition_bills WHERE enrollmentId=?`,
    )
    .run(id);
  assert.equal(await occupiedSeats(db, cls.id), 2);
  const catalog = await api("/catalog");
  assert.equal(catalog.classes.find((c) => c.id === cls.id).enrolled, 2);
  await api("/enrollments", "POST", form, 409);
  await api(`/admin/classes/${cls.id}`, "PATCH", { capacity: 1 }, 409);
  const route = `/admin/enrollments/${id}`;
  await api(route, "PATCH", { status: "cancelled" }, 409);
  await api(route, "PATCH", { userId: null }, 409);
  await api(
    `/admin/enrollments/${other.lastInsertRowid}`,
    "PATCH",
    { status: "confirmed" },
    409,
  );
  await db
    .prepare("UPDATE payments SET status='cancelled' WHERE enrollmentId=?")
    .run(id);
  assert.equal(await occupiedSeats(db, cls.id), 1);
  await db
    .prepare("UPDATE payments SET status='review' WHERE enrollmentId=?")
    .run(id);
  assert.equal(await occupiedSeats(db, cls.id), 2);
  await db
    .prepare(
      "UPDATE payments SET status='paid',paidAt='2026-01-01',reference='sample' WHERE enrollmentId=?",
    )
    .run(id);
  assert.equal(await occupiedSeats(db, cls.id), 2);
  await assertSeatAvailable(db, { ...cls, capacity: 2 }, id);
  await api(route, "PATCH", { status: "confirmed" });
  assert.equal(await occupiedSeats(db, cls.id), 2);
});
