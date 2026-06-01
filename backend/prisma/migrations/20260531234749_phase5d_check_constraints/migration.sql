-- CHECK: salary_min <= salary_max (raw SQL required; Prisma DSL cannot express CHECK constraints)
-- "Position" is a PostgreSQL reserved word — must be quoted in all raw SQL
ALTER TABLE "Position"
  ADD CONSTRAINT "Position_salary_check" CHECK (salary_min IS NULL OR salary_max IS NULL OR salary_min <= salary_max);

-- CHECK: score between 0 and 100
ALTER TABLE "Interview"
  ADD CONSTRAINT "Interview_score_check" CHECK (score IS NULL OR (score >= 0 AND score <= 100));

-- CHECK: endDate >= startDate on Education
ALTER TABLE "Education"
  ADD CONSTRAINT "Education_date_range_check" CHECK ("endDate" IS NULL OR "endDate" >= "startDate");

-- CHECK: endDate >= startDate on WorkExperience
ALTER TABLE "WorkExperience"
  ADD CONSTRAINT "WorkExperience_date_range_check" CHECK ("endDate" IS NULL OR "endDate" >= "startDate");
