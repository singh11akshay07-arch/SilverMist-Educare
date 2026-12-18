-- Additive metadata for PDF originals stored in Cloudflare R2.
CREATE TABLE IF NOT EXISTS pdf_source_files (
 id TEXT PRIMARY KEY,
 object_key TEXT NOT NULL UNIQUE,
 original_name TEXT NOT NULL,
 kind TEXT NOT NULL CHECK(kind IN ('exam','memorandum')),
 grade TEXT NOT NULL,
 subject_id INTEGER NOT NULL REFERENCES subjects(id),
 uploaded_by TEXT NOT NULL REFERENCES users(id),
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_pdf_source_grade_subject ON pdf_source_files(grade,subject_id,created_at);
