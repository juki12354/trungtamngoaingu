import {
  checkSchedule,
  formatSchedule,
  occupiedEnrollment,
  today,
} from "./domain.js";
import { classDates } from "./public-content.js";
import { schemas } from "./schemas.js";
import { campuses } from "./campuses.js";

const array = (value) =>
  Array.isArray(value) ? value : JSON.parse(value || "[]");
const dayAfter = (date, days) => {
  const cursor = new Date(`${date}T00:00:00Z`);
  cursor.setUTCDate(cursor.getUTCDate() + days);
  return cursor.toISOString().slice(0, 10);
};
const shiftMatches = (slot, shift) => {
  const weekend = slot.weekdays.every((day) => day >= 6);
  return shift === "CUOITUAN"
    ? weekend
    : !weekend &&
        (shift === "SANG"
          ? slot.startTime < "12:00"
          : slot.startTime >= "16:00");
};

// Move a new cohort past genuine timetable conflicts. Existing classes and
// enrollments are never rescheduled, reopened, or deleted.
function availableDates(slot, lessons, referenceDate, classes) {
  let earliest = dayAfter(referenceDate, 14);
  for (let attempt = 0; attempt <= classes.length; attempt++) {
    const candidate = {
      ...slot,
      ...classDates(slot.weekdays, lessons, dayAfter(earliest, -14)),
    };
    let blockedUntil = "";
    for (const other of classes) {
      if (
        ["cancelled", "completed"].includes(other.status) ||
        other.endDate < candidate.startDate ||
        other.startDate > candidate.endDate
      )
        continue;
      try {
        checkSchedule(candidate, [other]);
      } catch (error) {
        if (error.status !== 409) throw error;
        if (other.endDate > blockedUntil) blockedUntil = other.endDate;
      }
    }
    if (!blockedUntil) return candidate;
    earliest = dayAfter(blockedUntil, 1);
  }
  return null;
}

export async function ensureUpcomingClasses(db, referenceDate = today()) {
  return db.transaction(async () => {
    // A transaction shares one PostgreSQL client across all three reads.
    const courses = await db.prepare("SELECT * FROM courses ORDER BY id").all();
    const teachers = await db
      .prepare("SELECT * FROM teachers ORDER BY id")
      .all();
    const classes = await db
      .prepare(
        `SELECT classes.*, (SELECT count(*) FROM enrollments e WHERE e.classId=classes.id AND ${occupiedEnrollment}) AS enrolled FROM classes ORDER BY startDate DESC,id DESC`,
      )
      .all();
    const open = new Set(
      classes
        .filter(
          (cls) =>
            cls.status === "enrolling" &&
            cls.startDate > referenceDate &&
            cls.endDate >= cls.startDate &&
            cls.enrolled < cls.capacity,
        )
        .map((cls) => cls.courseId),
    );
    const names = new Set(classes.map((cls) => cls.name));
    const result = { added: [], unavailable: [] };
    for (const course of courses) {
      if (open.has(course.id)) continue;
      const history = classes.filter((cls) => cls.courseId === course.id);
      const qualified = teachers.filter((teacher) =>
        array(teacher.languages).includes(course.language),
      );
      if (
        !history.length ||
        !qualified.length ||
        !Number.isInteger(course.lessons) ||
        course.lessons < 1 ||
        course.lessons > 500
      ) {
        result.unavailable.push(course.id);
        continue;
      }
      const templates = history
        .map((cls) => ({ ...cls, weekdays: array(cls.weekdays) }))
        .filter(
          (cls) =>
            cls.weekdays.length &&
            cls.weekdays.every(
              (day) => Number.isInteger(day) && day >= 1 && day <= 7,
            ) &&
            /^\d{2}:\d{2}$/.test(cls.startTime) &&
            /^\d{2}:\d{2}$/.test(cls.endTime) &&
            cls.startTime < cls.endTime &&
            cls.room.trim() &&
            qualified.some((teacher) => teacher.id === cls.teacherId),
        );
      const campus =
        templates[0]?.campus || history[0]?.campus || campuses[0].name;
      const room =
        templates[0]?.room ||
        classes.find((cls) => cls.campus === campus && cls.room.trim())?.room ||
        "101";
      const schoolAge = ["Trẻ em", "Thiếu niên"].includes(course.category);
      const defaults = [
        {
          weekdays: schoolAge ? [6, 7] : [1, 3],
          startTime: "08:00",
          endTime: schoolAge ? "09:30" : "10:00",
        },
        {
          weekdays: [2, 4],
          startTime: course.category === "Trẻ em" ? "17:00" : "18:30",
          endTime:
            course.category === "Trẻ em"
              ? "18:30"
              : schoolAge
                ? "20:00"
                : "20:30",
        },
        {
          weekdays: [6, 7],
          startTime: schoolAge ? "15:00" : "08:00",
          endTime: schoolAge ? "16:30" : "10:00",
        },
      ];
      let created = 0;
      for (const [index, shift] of ["SANG", "TOI", "CUOITUAN"].entries()) {
        const preferred = templates.filter((template) =>
          shiftMatches(template, shift),
        );
        const slots = [
          ...preferred,
          {
            ...defaults[index],
            campus,
            room,
            capacity: templates[0]?.capacity || 18,
          },
        ];
        let best;
        for (const slot of slots) {
          for (const teacher of [...qualified].sort(
            (a, b) =>
              Number(b.id === slot.teacherId) - Number(a.id === slot.teacherId),
          )) {
            const candidate = availableDates(
              {
                ...slot,
                courseId: course.id,
                teacherId: teacher.id,
                status: "enrolling",
              },
              course.lessons,
              referenceDate,
              classes,
            );
            if (candidate && (!best || candidate.startDate < best.startDate))
              best = candidate;
          }
        }
        if (!best) continue;
        const baseName = `AUTO-${course.id}-${best.startDate.replaceAll("-", "")}-${shift}`;
        let name = baseName,
          suffix = 2;
        while (names.has(name)) name = `${baseName}-${suffix++}`;
        const row = schemas.classes.parse({
          ...best,
          name,
          schedule: formatSchedule(best),
        });
        const keys = Object.keys(row);
        const saved = await db
          .prepare(
            `INSERT INTO classes (${keys.join(",")}) VALUES (${keys.map(() => "?").join(",")})`,
          )
          .run(
            ...keys.map((key) =>
              Array.isArray(row[key]) ? JSON.stringify(row[key]) : row[key],
            ),
          );
        const id = Number(saved.lastInsertRowid);
        classes.push({
          ...row,
          id,
          enrolled: 0,
          weekdays: JSON.stringify(row.weekdays),
        });
        names.add(name);
        result.added.push(id);
        created++;
      }
      if (!created) result.unavailable.push(course.id);
    }
    return result;
  });
}
