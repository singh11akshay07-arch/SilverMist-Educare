-- SilverMist Zoom Virtual Classroom. Additive only; does not alter existing learner or parent records.
CREATE TABLE IF NOT EXISTS zoom_class_sessions (
 id TEXT PRIMARY KEY,
 meeting_id TEXT NOT NULL UNIQUE,
 topic TEXT NOT NULL,
 description TEXT,
 grade TEXT NOT NULL CHECK(grade IN ('R','1','2','3','4','5','6','7')),
 subject_id INTEGER NOT NULL REFERENCES subjects(id),
 student_id TEXT REFERENCES students(id),
 start_time TEXT NOT NULL,
 timezone TEXT NOT NULL DEFAULT 'Africa/Johannesburg',
 duration_minutes INTEGER NOT NULL,
 join_url TEXT NOT NULL,
 host_start_url TEXT NOT NULL,
 meeting_password TEXT,
 status TEXT NOT NULL DEFAULT 'scheduled' CHECK(status IN ('scheduled','cancelled','completed')),
 created_by TEXT NOT NULL REFERENCES users(id),
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
 updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_zoom_sessions_student_time ON zoom_class_sessions(student_id,grade,start_time,status);
CREATE INDEX IF NOT EXISTS idx_zoom_sessions_teacher_time ON zoom_class_sessions(created_by,start_time,status);
