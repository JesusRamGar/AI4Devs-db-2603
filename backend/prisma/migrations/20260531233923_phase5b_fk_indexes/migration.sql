-- FK indexes on existing tables (PostgreSQL does not auto-index FK columns)
CREATE INDEX "Education_candidateId_idx" ON "Education"("candidateId");
CREATE INDEX "WorkExperience_candidateId_idx" ON "WorkExperience"("candidateId");
CREATE INDEX "Resume_candidateId_idx" ON "Resume"("candidateId");

-- FK indexes on new tables
CREATE INDEX "Employee_companyId_idx" ON "Employee"("companyId");
CREATE INDEX "Position_companyId_idx" ON "Position"("companyId");
CREATE INDEX "Position_interviewFlowId_idx" ON "Position"("interviewFlowId");
CREATE INDEX "Application_positionId_idx" ON "Application"("positionId");
CREATE INDEX "Application_candidateId_idx" ON "Application"("candidateId");
CREATE INDEX "Interview_applicationId_idx" ON "Interview"("applicationId");
CREATE INDEX "Interview_interviewStepId_idx" ON "Interview"("interviewStepId");
CREATE INDEX "Interview_employeeId_idx" ON "Interview"("employeeId");
CREATE INDEX "InterviewStep_interviewFlowId_idx" ON "InterviewStep"("interviewFlowId");
CREATE INDEX "InterviewStep_interviewTypeId_idx" ON "InterviewStep"("interviewTypeId");
