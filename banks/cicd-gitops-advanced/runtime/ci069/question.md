# [SEV-2 Alert] Jenkinsfile Pipeline for apex

Automated health checks flagged **Jenkinsfile Pipeline for apex** (`CI069`) after a routine config audit.

- **Affected file:** `/opt/gitops/jenkins/apex/Jenkinsfile`
- **Symptom:** Service compliance verification failed because the expected setting **`Build-apex`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/jenkins/apex/Jenkinsfile` and remediate the faulty directive so **`Build-apex`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
