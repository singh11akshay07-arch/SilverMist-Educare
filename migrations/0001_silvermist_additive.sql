-- SilverMist Edu_Care additive migration.
-- Creates new tables/indexes only. No existing table or record is dropped or rewritten.
CREATE TABLE IF NOT EXISTS student_accounts (
 id TEXT PRIMARY KEY, student_id TEXT NOT NULL UNIQUE REFERENCES students(id),
 username TEXT NOT NULL UNIQUE COLLATE NOCASE, password_hash TEXT NOT NULL,
 active INTEGER NOT NULL DEFAULT 1, must_change_password INTEGER NOT NULL DEFAULT 1,
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, last_login_at TEXT
);
CREATE TABLE IF NOT EXISTS student_achievements (
 id TEXT PRIMARY KEY, student_id TEXT NOT NULL REFERENCES students(id), badge_key TEXT NOT NULL,
 badge_title TEXT NOT NULL, description TEXT, awarded_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
 awarded_by TEXT REFERENCES users(id), UNIQUE(student_id,badge_key)
);
CREATE TABLE IF NOT EXISTS parent_notifications (
 id TEXT PRIMARY KEY, parent_id TEXT NOT NULL REFERENCES users(id), title TEXT NOT NULL,
 message TEXT NOT NULL, read_at TEXT, created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS platform_settings (
 setting_key TEXT PRIMARY KEY, setting_value TEXT NOT NULL, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_students_parent ON students(parent_id,active);
CREATE INDEX IF NOT EXISTS idx_enrolments_status_date ON enrolments(status,application_date);
CREATE INDEX IF NOT EXISTS idx_payments_parent_date ON payments(parent_id,created_at);
CREATE INDEX IF NOT EXISTS idx_lessons_grade_subject_month ON lessons(grade,subject_id,month_key,published);
CREATE INDEX IF NOT EXISTS idx_month_access_student ON student_month_access(student_id,month_key);
CREATE INDEX IF NOT EXISTS idx_attempts_student ON assessment_attempts(student_id,started_at);
