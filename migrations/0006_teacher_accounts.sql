-- SilverMist teacher accounts.
-- Teacher credentials retain the existing users/password-hash storage and session model,
-- while this table identifies teacher-role accounts without changing the live users CHECK constraint.
CREATE TABLE IF NOT EXISTS teacher_accounts (
  user_id TEXT PRIMARY KEY NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
