# SilverMist Edu_Care
**Zero Pressure, Just Progress.**

This is the first deployable foundation for SilverMist Edu_Care.

Included:
- Responsive branded website
- Parent registration and sign-in, plus a separate administrator login entry on the homepage
- Password hashing (PBKDF2)
- Signed login tokens
- Parent dashboard and add-child form
- Initial admin dashboard statistics
- Cloudflare Worker + existing D1 database configuration

This is not the finished platform yet. Enrolment approval, payment workflows, lesson/material management, online assessments, automatic marking and parent reports will be added in later stages.

## Before deployment
1. In Cloudflare D1, open `silvermist-educare-db` and copy its Database ID.
2. Replace `REPLACE_WITH_YOUR_D1_DATABASE_ID` in `wrangler.toml`.
3. Connect this GitHub repository to Cloudflare Workers Builds, or deploy using Wrangler.
4. Set D1 binding name `DB` to `silvermist-educare-db`.
5. Set the static assets binding name `ASSETS` to the `public` directory.
6. Add Worker secrets `SESSION_SECRET` (long random secret) and `ADMIN_SETUP_KEY` (temporary secret).

## Create first admin
POST `/api/admin/setup` with JSON:
{"setup_key":"YOUR_SETUP_KEY","full_name":"SilverMist Administrator","email":"your-email@example.com","password":"Use-A-Unique-Password-At-Least-12-Chars"}

After the admin is created, remove `ADMIN_SETUP_KEY` from Worker secrets. Never put passwords or secrets in GitHub.

## Existing D1 schema
Expects the 17 tables already created in `silvermist-educare-db`: users, students, subjects, grade_subject_prices, enrolments, student_subjects, payments, payment_allocations, student_month_access, lessons, learning_materials, question_bank, assessments, assessment_questions, assessment_attempts and student_results.


## First administrator setup
After deployment, visit `/admin-setup/` to create the first administrator. The setup page checks whether an administrator already exists and closes after the first admin is created. Keep `ADMIN_SETUP_KEY` as a Worker secret only until the account is created, then remove that secret from Cloudflare. Never put the setup key or passwords in GitHub.
