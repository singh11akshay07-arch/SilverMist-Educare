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
- PDF originals: Cloudflare R2 bucket `silvermist-educare-files`, binding `FILES` (new; create the bucket before deployment)
- Session signing secret: existing Worker secret `SESSION_SECRET` (do not replace it)

`wrangler.toml` intentionally retains the above values. Do not create a new database or change the ID.

## Before deploying: apply the additive migrations

The existing database schema supplied for this upgrade does not yet contain `student_accounts`, `student_achievements`, `parent_notifications`, or `platform_settings`. The migrations create additional tables, indexes and missing primary-school subjects only. They do not drop, rename, or rewrite existing tables or records.

1. Open Cloudflare Dashboard → Workers & Pages → D1 → `silvermist-educare-db` → Console.
2. Run the additive SQL files in order: `0001_silvermist_additive.sql`, `0002_primary_subjects_and_question_indexes.sql`, then `0003_pdf_source_files.sql`. Run each file once in the D1 Console.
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
3. In Worker Settings → Bindings, add an R2 bucket binding named `FILES` and point it to the bucket `silvermist-educare-files`. Create that bucket under R2 first. Keep existing `DB` and `ASSETS` bindings unchanged.
4. Open `https://silvermist-educare.jaswebsol.workers.dev/api/health`. Expected response includes `"ok":true`.
5. Sign in using the existing administrator email and password. Do not use the first-admin setup page.
6. Test parent login and registration, add a test child if appropriate, and test the new admin sections before inviting parents/students.

## Main features in this release

- New SilverMist visual identity, responsive homepage, logo and PWA install metadata.
- Existing parent registration/login and administrator login preserved.
- Parent portal: add children, submit enrolment applications, submit payment references, view payment/enrolment history and request progress reports.
- Administrator portal: overview metrics, parent/student lists, create student login credentials, manage grade/subject monthly prices, approve/reject enrolments, confirm/reject payments, grant permanent month access, create lessons/resources/assessments/questions, search/filter/edit/delete questions, copy permanent question IDs, attach questions without manually typing IDs, PDF Test Converter with R2 storage and browser text extraction, and mark written answers.
- Student portal: separate username login, grade-scoped lessons, worksheets/PDF resources, tests, saved answers/resumable in-progress attempt, objective auto-marking, results and achievement display. Approved `student_subjects` enrolments grant learning access without requiring a payment allocation; existing `student_month_access` remains supported.
- Paid-month access is recorded by student/subject/month in `student_month_access`; it is not removed when a later month expires.
- PWA manifest, app icons, service worker and offline shell fallback.

## Important operational notes and current limitations

This release provides the integrated application foundation and working API/UI flows for the features listed above, but it is not a fully audited commercial school-management product.

- Payments are recorded for manual administrator verification; this is not a payment-gateway integration.
- PDF originals uploaded through PDF Test Converter are stored in the new R2 `FILES` binding. The browser uses PDF.js to extract selectable text. Scanned image-only PDFs are detected but OCR is not configured; the converter reports this rather than inventing text. A teacher must review extracted questions and manually verify answers before saving. PDF converter originals are stored in R2; they are not automatically published to students.
- Reports can be printed or saved as PDF through the browser print dialog; a server-generated PDF export is not included.
- Student accounts are created by an administrator. Share credentials privately and encourage a password change; a self-service password reset flow is not included.
- Assessment scheduling uses the existing `available_from` and `available_until` fields. Written responses require administrator marking.
- This release does not include email/SMS notifications, automated recurring billing, a payment gateway, or a full parent self-service profile editor.
- Before production use with real learner data, perform end-to-end tests with a test parent/student and have the security and privacy setup reviewed.

## API overview

Public: `GET /api/health`, `POST /api/register`, `POST /api/login`, `POST /api/student/login`.

Authenticated routes cover dashboards, children, pricing, enrolments, payments, permanent paid-month access, lessons, learning resources, assessments, questions, assessment attempts/answers, marking, reports, and achievements. Role checks are enforced in the Worker, not only in the browser.

## Local checks performed for this package

- Inspected the uploaded ZIP's actual Worker, browser JavaScript, HTML, CSS, migrations, Wrangler configuration and logo assets.
- `node --check` passed for `src/worker.js` and `public/app.js`.
- The new curriculum migration was run against a representative SQLite subjects table and confirmed to be re-runnable without duplicate subjects.
- The new PDF metadata migration was run against a representative SQLite schema.
- Confirmed that the Worker name, D1 database name/ID, existing `DB`/`ASSETS` bindings, and original logo asset files were preserved.

A live Cloudflare deployment and real D1 login/workflow test cannot be performed from this package build environment. Verify using the Cloudflare checklist above before treating the site as production-ready.

## Curriculum subjects

Migration `0002_primary_subjects_and_question_indexes.sql` adds missing common primary-school subjects without duplicating existing entries: Natural Sciences, Social Sciences, Life Skills, Creative Arts, Technology, Life Orientation, and Economic and Management Sciences. Existing English, Afrikaans and Mathematics entries are preserved. No isiZulu subject is added. After migration, set the relevant grade/subject prices in the Admin Grade Prices section before parents can select those subjects in new enrolments.

## PDF converter requirements and limits

Create the R2 bucket `silvermist-educare-files` and bind it to this Worker as `FILES`. PDF uploads are limited to 15 MB each. Text extraction runs in the administrator's browser using PDF.js from a CDN, so the admin device needs internet access. The converter can identify image-only scans but OCR is not included. Extracted question blocks are suggestions and must be edited and verified by an administrator. The converter does not publish assessments automatically.

## Verification status

The source files were inspected and modified. JavaScript syntax checks are run locally before packaging. This environment cannot sign into your live Cloudflare account, inspect private D1 rows, create your R2 bucket, or run Android end-to-end tests against your actual student account. Therefore student login, parent/admin login, actual enrolment relationships, live uploads, assessment submission and results must be verified after deployment using the checklist above. Do not treat those live tests as completed until you run them.
