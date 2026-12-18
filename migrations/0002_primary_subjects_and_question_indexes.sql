-- SilverMist additive curriculum migration. Keeps all existing subject IDs and records.
-- Adds commonly taught South African primary-school subjects except isiZulu.
INSERT INTO subjects(name,active)
SELECT 'Natural Sciences',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Natural Sciences'));
INSERT INTO subjects(name,active)
SELECT 'Social Sciences',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Social Sciences'));
INSERT INTO subjects(name,active)
SELECT 'Life Skills',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Life Skills'));
INSERT INTO subjects(name,active)
SELECT 'Creative Arts',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Creative Arts'));
INSERT INTO subjects(name,active)
SELECT 'Technology',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Technology'));
INSERT INTO subjects(name,active)
SELECT 'Economic and Management Sciences',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Economic and Management Sciences'));
CREATE INDEX IF NOT EXISTS idx_question_bank_grade_subject ON question_bank(grade,subject_id);
CREATE INDEX IF NOT EXISTS idx_assessment_questions_assessment ON assessment_questions(assessment_id,question_order);
INSERT INTO subjects(name,active)
SELECT 'Life Orientation',1
WHERE NOT EXISTS (SELECT 1 FROM subjects WHERE lower(name)=lower('Life Orientation'));
