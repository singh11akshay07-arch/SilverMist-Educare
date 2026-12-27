-- Admin-managed subject list on each student profile.
-- Existing enrolments, payment allocations, paid access and school records are not modified.
CREATE TABLE IF NOT EXISTS student_profile_subjects (
  student_id TEXT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  subject_id INTEGER NOT NULL REFERENCES subjects(id),
  updated_by TEXT REFERENCES users(id),
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY(student_id, subject_id)
);
CREATE INDEX IF NOT EXISTS idx_student_profile_subjects_student
  ON student_profile_subjects(student_id);

-- Seed each profile with subjects already present in historical/current enrolments
-- or permanent paid-month access. This is additive and safe to run more than once.
INSERT OR IGNORE INTO student_profile_subjects(student_id, subject_id)
SELECT DISTINCT e.student_id, ss.subject_id
FROM student_subjects ss
JOIN enrolments e ON e.id = ss.enrolment_id;
INSERT OR IGNORE INTO student_profile_subjects(student_id, subject_id)
SELECT DISTINCT student_id, subject_id FROM student_month_access;
