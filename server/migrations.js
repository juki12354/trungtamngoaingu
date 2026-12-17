export function migrate(db) {
  const add = (table, column, definition) => {
    if (
      !db
        .prepare(`PRAGMA table_info(${table})`)
        .all()
        .some((c) => c.name === column)
    )
      db.exec(`ALTER TABLE ${table} ADD COLUMN ${column} ${definition}`);
  };
  db.exec("BEGIN IMMEDIATE");
  try {
    if (
      db
        .prepare(
          "SELECT 1 FROM sqlite_master WHERE type='table' AND name='courses'",
        )
        .get()
    )
      add("courses", "levelCode", "TEXT NOT NULL DEFAULT ''");
    if (
      db
        .prepare(
          "SELECT 1 FROM sqlite_master WHERE type='table' AND name='questions'",
        )
        .get()
    ) {
      add("questions", "levelCode", "TEXT NOT NULL DEFAULT ''");
      add("questions", "skill", "TEXT NOT NULL DEFAULT 'vocabulary'");
      add("questions", "assessment", "TEXT NOT NULL DEFAULT 'legacy'");
    }
    add("placement_results", "analysis", "TEXT NOT NULL DEFAULT '{}'");
    if (
      db
        .prepare(
          "SELECT 1 FROM sqlite_master WHERE type='table' AND name='news'",
        )
        .get()
    )
      add(
        "news",
        "authorId",
        "INTEGER REFERENCES users(id) ON DELETE SET NULL",
      );
    add(
      "metadata",
      "updatedBy",
      "INTEGER REFERENCES users(id) ON DELETE SET NULL",
    );
    add("metadata", "updatedAt", "TEXT");
    for (const table of [
      "courses",
      "questions",
      "placement_results",
      "placement_attempts",
    ])
      if (
        table !== "placement_attempts" &&
        db
          .prepare("SELECT 1 FROM sqlite_master WHERE type='table' AND name=?")
          .get(table)
      )
        add(table, "language", "TEXT NOT NULL DEFAULT 'en'");
    add("teachers", "languages", "TEXT NOT NULL DEFAULT '[\"en\"]'");
    add("teachers", "achievements", "TEXT NOT NULL DEFAULT ''");
    add("teachers", "nationality", "TEXT NOT NULL DEFAULT ''");
    add("classes", "weekdays", "TEXT NOT NULL DEFAULT '[]'");
    add("classes", "startTime", "TEXT NOT NULL DEFAULT ''");
    add("classes", "endTime", "TEXT NOT NULL DEFAULT ''");
    add("classes", "room", "TEXT NOT NULL DEFAULT ''");
    add("classes", "status", "TEXT NOT NULL DEFAULT 'enrolling'");
    add("enrollments", "verifiedAt", "TEXT");
    add("enrollments", "verifiedBy", "INTEGER REFERENCES users(id)");
    add("contacts", "status", "TEXT NOT NULL DEFAULT 'new'");
    add("contacts", "note", "TEXT NOT NULL DEFAULT ''");
    add("contacts", "kind", "TEXT NOT NULL DEFAULT 'consultation'");
    add("contacts", "age", "INTEGER");
    add(
      "contacts",
      "courseId",
      "INTEGER REFERENCES courses(id) ON DELETE SET NULL",
    );
    add("contacts", "campus", "TEXT NOT NULL DEFAULT ''");
    add("placement_results", "review", "TEXT NOT NULL DEFAULT '[]'");
    db.exec(`
      CREATE TABLE IF NOT EXISTS placement_attempts (token TEXT PRIMARY KEY, userId INTEGER REFERENCES users(id), questions TEXT NOT NULL, expires INTEGER NOT NULL, result TEXT);
      CREATE TABLE IF NOT EXISTS materials (id INTEGER PRIMARY KEY, classId INTEGER NOT NULL REFERENCES classes(id), title TEXT NOT NULL, lesson TEXT NOT NULL DEFAULT '', filename TEXT NOT NULL, mime TEXT NOT NULL, size INTEGER NOT NULL, content BLOB NOT NULL, createdAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
      CREATE TABLE IF NOT EXISTS audit_logs (id INTEGER PRIMARY KEY, actorId INTEGER REFERENCES users(id) ON DELETE SET NULL, action TEXT NOT NULL, resource TEXT NOT NULL, recordId INTEGER, createdAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP);
      CREATE INDEX IF NOT EXISTS enrollments_user_class ON enrollments(userId,classId);
      CREATE TABLE IF NOT EXISTS tuition_bills (
        enrollmentId INTEGER PRIMARY KEY REFERENCES enrollments(id) ON DELETE CASCADE,
        amount INTEGER NOT NULL CHECK(amount BETWEEN 0 AND 100000000),
        UNIQUE(enrollmentId,amount)
      );
      CREATE TABLE IF NOT EXISTS payments (
        id INTEGER PRIMARY KEY, enrollmentId INTEGER NOT NULL,
        amount INTEGER NOT NULL CHECK(amount>0), orderCode INTEGER UNIQUE NOT NULL,
        provider TEXT NOT NULL CHECK(provider IN ('demo','manual','payos')),
        isDemo INTEGER NOT NULL CHECK(isDemo IN (0,1)),
        status TEXT NOT NULL CHECK(status IN ('pending','paid','cancelled','review')),
        createdAt TEXT NOT NULL, paidAt TEXT, reportedAt TEXT, reference TEXT,
        linkId TEXT UNIQUE, checkoutUrl TEXT, bank TEXT, reason TEXT,
        resolvedBy INTEGER REFERENCES users(id), resolvedAt TEXT,
        FOREIGN KEY(enrollmentId,amount) REFERENCES tuition_bills(enrollmentId,amount),
        CHECK((status='paid' AND paidAt IS NOT NULL AND reference IS NOT NULL) OR (status!='paid' AND paidAt IS NULL)),
        CHECK(provider='manual' OR (provider='demo' AND isDemo=1) OR (provider='payos' AND isDemo=0)),
        UNIQUE(isDemo,reference)
      );
      CREATE UNIQUE INDEX IF NOT EXISTS one_current_payment ON payments(enrollmentId,isDemo) WHERE status!='cancelled';
      CREATE INDEX IF NOT EXISTS enrollment_history ON payments(enrollmentId,id);
      CREATE TABLE IF NOT EXISTS teacher_applications (
        id INTEGER PRIMARY KEY, userId INTEGER NOT NULL REFERENCES users(id),
        name TEXT NOT NULL, email TEXT NOT NULL, phone TEXT NOT NULL,
        language TEXT NOT NULL, levelCode TEXT NOT NULL, qualifications TEXT NOT NULL,
        experience INTEGER NOT NULL CHECK(experience BETWEEN 0 AND 60), coverLetter TEXT NOT NULL DEFAULT '',
        filename TEXT NOT NULL, mime TEXT NOT NULL, size INTEGER NOT NULL CHECK(size BETWEEN 1 AND 5242880), content BLOB NOT NULL,
        status TEXT NOT NULL DEFAULT 'submitted' CHECK(status IN ('submitted','test_assigned','review','approved','rejected')),
        feedback TEXT NOT NULL DEFAULT '', internalNote TEXT NOT NULL DEFAULT '', evaluation TEXT NOT NULL DEFAULT '{}',
        reviewedBy INTEGER REFERENCES users(id), reviewedAt TEXT, createdAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
      );
      CREATE UNIQUE INDEX IF NOT EXISTS active_teacher_application ON teacher_applications(userId,language) WHERE status!='rejected';
      CREATE TABLE IF NOT EXISTS teacher_assessments (
        id INTEGER PRIMARY KEY, applicationId INTEGER NOT NULL REFERENCES teacher_applications(id),
        language TEXT NOT NULL, levelCode TEXT NOT NULL, basis TEXT NOT NULL, reason TEXT NOT NULL DEFAULT '',
        questions TEXT NOT NULL, tasks TEXT NOT NULL, answers TEXT NOT NULL DEFAULT '{}', written TEXT NOT NULL DEFAULT '[]',
        status TEXT NOT NULL DEFAULT 'assigned' CHECK(status IN ('assigned','started','submitted','superseded')),
        startedAt INTEGER, expires INTEGER, submittedAt TEXT, score INTEGER,
        createdBy INTEGER NOT NULL REFERENCES users(id), createdAt TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
      );
      CREATE INDEX IF NOT EXISTS teacher_assessment_application ON teacher_assessments(applicationId,id);
      CREATE TABLE IF NOT EXISTS placement_attempt_questions (
        id INTEGER PRIMARY KEY,
        attemptToken TEXT NOT NULL REFERENCES placement_attempts(token) ON DELETE CASCADE,
        questionId INTEGER REFERENCES questions(id) ON DELETE SET NULL,
        position INTEGER NOT NULL CHECK(position>0), snapshot TEXT NOT NULL,
        selected INTEGER CHECK(selected BETWEEN 0 AND 3), UNIQUE(attemptToken,position)
      );
      CREATE INDEX IF NOT EXISTS attempt_questions_source ON placement_attempt_questions(questionId);
      CREATE TRIGGER IF NOT EXISTS unique_student_enrollment_insert BEFORE INSERT ON enrollments WHEN NEW.userId IS NOT NULL AND NEW.status!='cancelled' AND EXISTS(SELECT 1 FROM enrollments WHERE userId=NEW.userId AND classId=NEW.classId AND status!='cancelled') BEGIN SELECT RAISE(ABORT, 'UNIQUE constraint failed: enrollments.userId, enrollments.classId'); END;
      CREATE TRIGGER IF NOT EXISTS unique_student_enrollment_update BEFORE UPDATE OF userId,classId,status ON enrollments WHEN NEW.userId IS NOT NULL AND NEW.status!='cancelled' AND EXISTS(SELECT 1 FROM enrollments WHERE userId=NEW.userId AND classId=NEW.classId AND status!='cancelled' AND id!=NEW.id) BEGIN SELECT RAISE(ABORT, 'UNIQUE constraint failed: enrollments.userId, enrollments.classId'); END;
    `);
    add("payments", "qrCode", "TEXT");
    add("payments", "qrExpiresAt", "TEXT");
    add("tuition_bills", "guestHash", "TEXT");
    add("tuition_bills", "guestUntil", "TEXT");
    add("placement_attempts", "language", "TEXT NOT NULL DEFAULT 'en'");
    add("placement_attempts", "assessment", "TEXT NOT NULL DEFAULT 'legacy'");
    if (
      !db
        .prepare("SELECT 1 FROM metadata WHERE key='structured-schedules-v1'")
        .get()
    ) {
      for (const row of db.prepare("SELECT * FROM classes").all()) {
        const weekdays = [...row.schedule.matchAll(/Thứ ([2-7])/g)].map(
          (m) => Number(m[1]) - 1,
        );
        if (/Chủ nhật|CN/.test(row.schedule)) weekdays.push(7);
        const times = row.schedule.match(/\d{2}:\d{2}/g) || [];
        db.prepare(
          "UPDATE classes SET weekdays=?,startTime=?,endTime=? WHERE id=?",
        ).run(
          JSON.stringify([...new Set(weekdays)]),
          times[0] || "",
          times[1] || "",
          row.id,
        );
      }
      db.prepare(
        "INSERT INTO metadata(key,value) VALUES ('structured-schedules-v1','1')",
      ).run();
    }
    db.exec("COMMIT");
  } catch (e) {
    db.exec("ROLLBACK");
    throw e;
  }
}
