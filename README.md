# SilverMist Edu_Care

**Zero Pressure, Just Progress.**

This project upgrades the existing SilverMist Edu_Care Cloudflare Worker and D1 application. It keeps the existing Worker name, D1 database name/ID, `DB` and `ASSETS` bindings, existing parent/admin user records, and existing password-hash format (PBKDF2-HMAC-SHA256, 100,000 iterations).

## Preserved Cloudflare configuration

- Worker: `silvermist-educare`
- Main file: `src/worker.js`
- D1 database: `silvermist-educare-db`
- D1 database ID: `6ac2ce00-0982-4016-b597-430d265ffc24`
- D1 binding: `DB`
- Static assets: `public/`, binding `ASSETS`
- Session signing secret: existing Worker secret `SESSION_SECRET` (do not replace it)

`wrangler.toml` intentionally retains the above values. Do not create a new database or change the ID.

## Before deploying: apply the additive migration

The existing database schema supplied for this upgrade does not yet contain `student_accounts`, `student_achievements`, `parent_notifications`, or `platform_settings`. The migration creates those additional tables and indexes only. It does not drop, rename, or rewrite existing tables or records.

1. Open Cloudflare Dashboard → Workers & Pages → D1 → `silvermist-educare-db` → Console.
2. Open `migrations/0001_silvermist_additive.sql` in this project and copy its complete contents.
3. Paste the SQL into the D1 Console and run it once.
4. Confirm the new tables exist with:

```sql
SELECT name FROM sqlite_master WHERE type='table' ORDER BY name;
```

Do not run the migration repeatedly unless you have checked the console output. The statements use `IF NOT EXISTS`, so they are safe to re-run in normal circumstances.

## Secrets — important

- Keep the existing `SESSION_SECRET` Worker secret exactly as it is. Existing sessions signed with that secret remain verifiable until expiry.
- Do not put secrets, passwords, or API keys in GitHub.
- `ADMIN_SETUP_KEY` is only for first-time admin creation. Your database already has an administrator, so do not use the setup page and do not create another admin. If the temporary setup secret is still present, remove it only if you are sure it is no longer needed; this does not affect `SESSION_SECRET`.

## GitHub upload using Android

1. Keep a backup copy of the current repository ZIP.
2. Extract this final project ZIP on your phone.
3. Open the existing repository `singh11akshay07-arch/SilverMist-Educare` on GitHub.
4. Upload/replace the project files in the repository with the contents of this ZIP. Keep the existing repository; do not create a new repository.
5. Confirm `wrangler.toml`, `src/worker.js`, `public/`, and `migrations/` are at the repository root as shown in the ZIP.
6. Commit the changes. If Cloudflare Workers Builds is connected to this GitHub repository, the commit should trigger deployment. Otherwise use the existing Cloudflare deployment method.

## Cloudflare deployment checks

After the GitHub commit/deployment:

1. In Cloudflare → Workers & Pages → `silvermist-educare` → Settings → Bindings, verify `DB` still points to `silvermist-educare-db` and `ASSETS` points to the `public` assets directory.
2. In Worker Settings → Variables and Secrets, verify `SESSION_SECRET` is still present. Do not reveal or paste its value into GitHub or chat.
3. Open `https://silvermist-educare.jaswebsol.workers.dev/api/health`. Expected response includes `"ok":true`.
4. Sign in using the existing administrator email and password. Do not use the first-admin setup page.
5. Test parent login and registration, add a test child if appropriate, and test the new admin sections before inviting parents/students.

## Main features in this release

- New SilverMist visual identity, responsive homepage, logo and PWA install metadata.
- Existing parent registration/login and administrator login preserved.
- Parent portal: add children, submit enrolment applications, submit payment references, view payment/enrolment history and request progress reports.
- Administrator portal: overview metrics, parent/student lists, create student login credentials, manage grade/subject monthly prices, approve/reject enrolments, confirm/reject payments, grant permanent month access, create lessons/resources/assessments/questions, and mark written answers.
- Student portal: separate username login, grade-scoped lessons and assessments, saved answers/resumable in-progress attempt, objective auto-marking, results and achievement display.
- Paid-month access is recorded by student/subject/month in `student_month_access`; it is not removed when a later month expires.
- PWA manifest, app icons, service worker and offline shell fallback.

## Important operational notes and current limitations

This release provides the integrated application foundation and working API/UI flows for the features listed above, but it is not a fully audited commercial school-management product.

- Payments are recorded for manual administrator verification; this is not a payment-gateway integration.
- Large file storage is not configured because the existing Worker has no R2 binding. Add learning-resource URLs from an appropriate storage provider; do not use D1 as a large-file store.
- Reports can be printed or saved as PDF through the browser print dialog; a server-generated PDF export is not included.
- Student accounts are created by an administrator. Share credentials privately and encourage a password change; a self-service password reset flow is not included.
- Assessment scheduling uses the existing `available_from` and `available_until` fields. Written responses require administrator marking.
- This release does not include email/SMS notifications, automated recurring billing, a payment gateway, or a full parent self-service profile editor.
- Before production use with real learner data, perform end-to-end tests with a test parent/student and have the security and privacy setup reviewed.

## API overview

Public: `GET /api/health`, `POST /api/register`, `POST /api/login`, `POST /api/student/login`.

Authenticated routes cover dashboards, children, pricing, enrolments, payments, permanent paid-month access, lessons, learning resources, assessments, questions, assessment attempts/answers, marking, reports, and achievements. Role checks are enforced in the Worker, not only in the browser.

## Local checks performed for this package

- JavaScript syntax check (`node --check`) for Worker and browser app.
- Additive migration executed against a representative SQLite schema matching the supplied D1 table definitions.
- Existing administrator row verified to remain after migration.

A live Cloudflare deployment and real D1 login/workflow test cannot be performed from this package build environment. Verify using the Cloudflare checklist above before treating the site as production-ready.
