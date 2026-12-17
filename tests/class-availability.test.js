import { test } from "node:test";
import assert from "node:assert/strict";
import { mkdtempSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { createApp } from "./helpers/app.js";
import { ensureUpcomingClasses } from "../server/class-availability.js";
import { assertScheduleAsync, today } from "../server/domain.js";

const rows = (db, table) =>
  db.prepare(`SELECT * FROM ${table} ORDER BY id`).all();
const dayAfter = (date, days) => {
  const value = new Date(`${date}T00:00:00Z`);
  value.setUTCDate(value.getUTCDate() + days);
  return value.toISOString().slice(0, 10);
};
async function insert(db, table, data) {
  const keys = Object.keys(data);
  const result = await db
    .prepare(
      `INSERT INTO ${table} (${keys.join(",")}) VALUES (${keys.map(() => "?").join(",")})`,
    )
    .run(...keys.map((key) => data[key]));
  return Number(result.lastInsertRowid);
}
async function newCourse(db, name) {
  const { id: _id, ...course } = (await rows(db, "courses"))[0];
  return insert(db, "courses", { ...course, name });
}
async function assertUsableClasses(db, ids, referenceDate) {
  const courses = await rows(db, "courses");
  const teachers = await rows(db, "teachers");
  const classes = await rows(db, "classes");
  for (const id of ids) {
    const cls = classes.find((row) => row.id === id);
    const course = courses.find((row) => row.id === cls.courseId);
    const teacher = teachers.find((row) => row.id === cls.teacherId);
    assert.equal(cls.status, "enrolling");
    assert.ok(cls.startDate > referenceDate);
    assert.ok(JSON.parse(teacher.languages).includes(course.language));
    assert.ok(cls.capacity > 0);
    const weekdays = JSON.parse(cls.weekdays);
    let sessions = 0;
    for (
      const date = new Date(`${cls.startDate}T00:00:00Z`);
      date.toISOString().slice(0, 10) <= cls.endDate;
      date.setUTCDate(date.getUTCDate() + 1)
    )
      if (weekdays.includes(date.getUTCDay() || 7)) sessions++;
    assert.equal(sessions, course.lessons, cls.name);
    assert.ok(
      weekdays.includes(
        new Date(`${cls.startDate}T00:00:00Z`).getUTCDay() || 7,
      ),
    );
    assert.ok(
      weekdays.includes(new Date(`${cls.endDate}T00:00:00Z`).getUTCDay() || 7),
    );
    await assertScheduleAsync(db, { ...cls, weekdays }, cls.id);
  }
}

test("class availability runs one query at a time on the transaction client", async () => {
  let busy = false;
  const db = {
    transaction: (run) => run(),
    prepare: () => ({
      async all() {
        assert.equal(busy, false, "overlapping queries on one connection");
        busy = true;
        await Promise.resolve();
        busy = false;
        return [];
      },
    }),
  };
  assert.deepEqual(await ensureUpcomingClasses(db), {
    added: [],
    unavailable: [],
  });
});

test("old courses gain three future choices without moving records, and later cohorts remain idempotent under concurrent calls", async () => {
  const app = await createApp({ dbPath: ":memory:", demo: true });
  const db = app.locals.db;
  try {
    await db.exec(
      "UPDATE classes SET startDate='2020-01-01',endDate='2020-03-31'; UPDATE courses SET tuition=1234567,description='Keep the edited course' WHERE id=1; UPDATE teachers SET achievements='Keep the edited profile' WHERE id=1;",
    );
    const before = {};
    for (const table of [
      "classes",
      "enrollments",
      "users",
      "courses",
      "teachers",
    ])
      before[table] = await rows(db, table);
    const first = await ensureUpcomingClasses(db, "2100-01-01");
    assert.deepEqual(first.unavailable, []);
    assert.equal(first.added.length, before.courses.length * 3);
    const after = await rows(db, "classes");
    for (const course of before.courses)
      assert.equal(
        after.filter(
          (cls) => cls.courseId === course.id && first.added.includes(cls.id),
        ).length,
        3,
        course.name,
      );
    await assertUsableClasses(db, first.added, "2100-01-01");
    assert.deepEqual(
      after.filter((cls) => before.classes.some((old) => old.id === cls.id)),
      before.classes,
    );
    for (const table of ["enrollments", "users", "courses", "teachers"])
      assert.deepEqual(await rows(db, table), before[table], table);

    const repeated = await Promise.all([
      ensureUpcomingClasses(db, "2100-01-01"),
      ensureUpcomingClasses(db, "2100-01-01"),
      ensureUpcomingClasses(db, "2100-01-01"),
    ]);
    assert.ok(repeated.every((result) => result.added.length === 0));
    assert.deepEqual(await rows(db, "classes"), after);

    const next = await ensureUpcomingClasses(db, "2101-01-01");
    assert.equal(next.added.length, before.courses.length * 3);
    assert.deepEqual(next.unavailable, []);
    await assertUsableClasses(db, next.added, "2101-01-01");
    assert.deepEqual(
      (await rows(db, "classes")).filter((cls) => !next.added.includes(cls.id)),
      after,
    );
    assert.equal(
      (await ensureUpcomingClasses(db, "2101-01-01")).added.length,
      0,
    );
  } finally {
    await db.close();
  }
});

test("renewed children's classes keep 90-minute sessions after school or on weekends", async () => {
  const app = await createApp({ dbPath: ":memory:", demo: true });
  const db = app.locals.db;
  try {
    const course = (await rows(db, "courses")).find(
      (row) => row.category === "Trẻ em",
    );
    await db
      .prepare(
        "UPDATE classes SET startDate='2020-01-01',endDate='2020-03-31' WHERE courseId=?",
      )
      .run(course.id);
    const result = await ensureUpcomingClasses(db);
    const added = (await rows(db, "classes")).filter((row) =>
      result.added.includes(row.id),
    );
    assert.equal(added.length, 3);
    const minutes = (time) => {
      const [hour, minute] = time.split(":").map(Number);
      return hour * 60 + minute;
    };
    for (const cls of added) {
      assert.equal(minutes(cls.endTime) - minutes(cls.startTime), 90);
      assert.ok(
        JSON.parse(cls.weekdays).every((day) => day >= 6) ||
          cls.startTime >= "16:00",
      );
    }
  } finally {
    await db.close();
  }
});

test("a course with one future class that has seats is left unchanged", async () => {
  const app = await createApp({ dbPath: ":memory:", demo: true });
  const db = app.locals.db;
  try {
    const courseId = (await rows(db, "courses"))[0].id;
    const cls = (await rows(db, "classes")).find(
      (row) => row.courseId === courseId,
    );
    await db
      .prepare("UPDATE classes SET status='cancelled' WHERE courseId=?")
      .run(courseId);
    await db
      .prepare(
        "UPDATE classes SET status='enrolling',startDate=?,endDate=?,capacity=100 WHERE id=?",
      )
      .run(dayAfter(today(), 30), dayAfter(today(), 120), cls.id);
    const before = await rows(db, "classes");
    const result = await ensureUpcomingClasses(db);
    assert.equal(result.added.length, 0);
    assert.deepEqual(await rows(db, "classes"), before);
  } finally {
    await db.close();
  }
});

test("full, already started, cancelled and completed classes do not prevent replenishment", async () => {
  const app = await createApp({ dbPath: ":memory:", demo: true });
  const db = app.locals.db;
  try {
    const courseId = await newCourse(db, "Availability boundary course");
    const { id: _id, ...template } = (await rows(db, "classes"))[0];
    for (const [index, status] of [
      "enrolling",
      "enrolling",
      "cancelled",
      "completed",
    ].entries()) {
      const id = await insert(db, "classes", {
        ...template,
        courseId,
        name: `AVAILABILITY-BOUNDARY-${index}`,
        startDate: index === 1 ? today() : dayAfter(today(), 14),
        endDate: dayAfter(today(), 120),
        status,
        capacity: 1,
      });
      if (index === 0)
        await insert(db, "enrollments", {
          classId: id,
          name: "Existing confirmed learner",
          email: "availability-full@example.com",
          phone: "0901234567",
          status: "confirmed",
        });
    }
    const before = await rows(db, "classes");
    const enrollments = await rows(db, "enrollments");
    const result = await ensureUpcomingClasses(db);
    assert.equal(result.added.length, 3);
    const added = (await rows(db, "classes")).filter((cls) =>
      result.added.includes(cls.id),
    );
    assert.ok(added.every((cls) => cls.courseId === courseId));
    await assertUsableClasses(db, result.added, today());
    assert.deepEqual(
      (await rows(db, "classes")).filter(
        (cls) => !result.added.includes(cls.id),
      ),
      before,
    );
    assert.deepEqual(await rows(db, "enrollments"), enrollments);
  } finally {
    await db.close();
  }
});

test("a new course awaits its first administrator-configured class without automatic publication", async () => {
  const app = await createApp({ dbPath: ":memory:", demo: true });
  const db = app.locals.db;
  try {
    const courseId = await newCourse(db, "New course without class history");
    const before = await rows(db, "classes");
    const result = await ensureUpcomingClasses(db);
    assert.deepEqual(result.unavailable, [courseId]);
    assert.deepEqual(result.added, []);
    assert.deepEqual(await rows(db, "classes"), before);
    assert.equal((await ensureUpcomingClasses(db)).added.length, 0);
  } finally {
    await db.close();
  }
});

test("a course without any qualified teacher is reported without inserting unusable classes", async () => {
  const app = await createApp({ dbPath: ":memory:", demo: true });
  const db = app.locals.db;
  try {
    const courseId = await newCourse(db, "Course awaiting a qualified teacher");
    const course = await db
      .prepare("SELECT * FROM courses WHERE id=?")
      .get(courseId);
    const { id: _id, ...template } = (await rows(db, "classes"))[0];
    await insert(db, "classes", {
      ...template,
      courseId,
      name: "AVAILABILITY-NO-QUALIFIED-TEACHER",
      startDate: "2020-01-01",
      endDate: "2020-03-31",
    });
    for (const teacher of await rows(db, "teachers"))
      await db
        .prepare("UPDATE teachers SET languages=? WHERE id=?")
        .run(
          JSON.stringify(
            JSON.parse(teacher.languages).filter(
              (code) => code !== course.language,
            ),
          ),
          teacher.id,
        );
    const before = await rows(db, "classes");
    const result = await ensureUpcomingClasses(db);
    assert.deepEqual(result.added, []);
    assert.ok(result.unavailable.includes(courseId));
    assert.deepEqual(await rows(db, "classes"), before);
  } finally {
    await db.close();
  }
});

test("catalog renews an existing historical database and accepts a new class while rejecting its expired predecessor", async () => {
  const path = join(
    mkdtempSync(join(tmpdir(), "vec-class-availability-")),
    "center.sqlite",
  );
  const app = await createApp({ dbPath: path, demo: true });
  const db = app.locals.db;
  let server;
  try {
    await db.exec(
      "UPDATE classes SET startDate='2020-01-01',endDate='2020-03-31'",
    );
    const before = await rows(db, "classes");
    const enrollments = await rows(db, "enrollments");
    server = app.listen(0, "127.0.0.1");
    await new Promise((resolve) => server.once("listening", resolve));
    const url = `http://127.0.0.1:${server.address().port}/api`;
    const response = await fetch(`${url}/catalog`);
    assert.equal(response.status, 200);
    const catalog = await response.json();
    for (const course of catalog.courses)
      assert.equal(
        catalog.classes.filter(
          (cls) =>
            cls.courseId === course.id &&
            cls.effectiveStatus === "enrolling" &&
            cls.enrolled < cls.capacity,
        ).length,
        3,
        course.name,
      );
    const renewed = await rows(db, "classes");
    await fetch(`${url}/catalog`);
    assert.deepEqual(await rows(db, "classes"), renewed);
    assert.deepEqual(
      renewed.filter((cls) => before.some((old) => old.id === cls.id)),
      before,
    );
    const selected = catalog.classes.find(
      (cls) => cls.effectiveStatus === "enrolling",
    );
    const registration = async (classId) => {
      const response = await fetch(`${url}/enrollments`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          classId,
          name: "Future learner",
          email: "future-class@example.com",
          phone: "0901234567",
        }),
      });
      return response.status;
    };
    assert.equal(await registration(selected.id), 201);
    assert.equal(await registration(before[0].id), 409);
    assert.deepEqual(
      (await rows(db, "enrollments")).filter((row) =>
        enrollments.some((old) => old.id === row.id),
      ),
      enrollments,
    );
  } finally {
    if (server) await new Promise((resolve) => server.close(resolve));
    await db.close();
  }
});
