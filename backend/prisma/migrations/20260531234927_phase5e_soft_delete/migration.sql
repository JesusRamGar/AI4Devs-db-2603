-- AlterTable
ALTER TABLE "Application" ADD COLUMN     "deletedAt" TIMESTAMP(3);

-- AlterTable
ALTER TABLE "Candidate" ADD COLUMN     "deletedAt" TIMESTAMP(3);

-- Partial indexes for soft-delete active-record queries (Prisma DSL cannot express partial indexes)
CREATE INDEX "Candidate_active_idx" ON "Candidate"("id") WHERE "deletedAt" IS NULL;
CREATE INDEX "Application_active_idx" ON "Application"("id") WHERE "deletedAt" IS NULL;
