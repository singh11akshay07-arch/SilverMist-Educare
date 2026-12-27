-- SilverMist primary-school subject catalogue expansion.
-- Idempotent: preserves existing subject IDs, pricing, enrolments and records.
-- isiZulu is intentionally not added.
INSERT INTO subjects(name,active)
SELECT 'English',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('English'));
INSERT INTO subjects(name,active)
SELECT 'Mathematics',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Mathematics'));
INSERT INTO subjects(name,active)
SELECT 'Afrikaans',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Afrikaans'));
INSERT INTO subjects(name,active)
SELECT 'Life Skills',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Life Skills'));
INSERT INTO subjects(name,active)
SELECT 'Natural Sciences',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Natural Sciences'));
INSERT INTO subjects(name,active)
SELECT 'Social Sciences',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Social Sciences'));
INSERT INTO subjects(name,active)
SELECT 'Technology',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Technology'));
INSERT INTO subjects(name,active)
SELECT 'Creative Arts',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Creative Arts'));
INSERT INTO subjects(name,active)
SELECT 'Economic and Management Sciences',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Economic and Management Sciences'));
INSERT INTO subjects(name,active)
SELECT 'Life Orientation',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Life Orientation'));
