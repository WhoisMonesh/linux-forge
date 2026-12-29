# [SEV-2 Alert] Jenkinsfile Pipeline for legacy

Automated health checks flagged **Jenkinsfile Pipeline for legacy** (`CI103`) after a routine config audit.

- **Affected file:** `/opt/gitops/jenkins/legacy/Jenkinsfile`
- **Symptom:** Service compliance verification failed because the expected setting **`Build-legacy`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/jenkins/legacy/Jenkinsfile` and remediate the faulty directive so **`Build-legacy`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
