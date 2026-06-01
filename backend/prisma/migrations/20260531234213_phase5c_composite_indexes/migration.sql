-- Composite query-pattern indexes (FK indexes applied separately in phase5b)
CREATE INDEX "Application_positionId_status_idx" ON "Application"("positionId", "status");
CREATE INDEX "Application_candidateId_status_idx" ON "Application"("candidateId", "status");
CREATE INDEX "Position_companyId_status_isVisible_idx" ON "Position"("companyId", "status", "is_visible");
CREATE INDEX "Position_status_isVisible_deadline_idx" ON "Position"("status", "is_visible", "application_deadline");
CREATE INDEX "Interview_applicationId_stepId_idx" ON "Interview"("applicationId", "interviewStepId");
