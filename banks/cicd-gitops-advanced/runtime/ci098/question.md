# [SEV-2 Alert] Jenkinsfile Pipeline for jet

Automated health checks flagged **Jenkinsfile Pipeline for jet** (`CI098`) after a routine config audit.

- **Affected file:** `/opt/gitops/jenkins/jet/Jenkinsfile`
- **Symptom:** Service compliance verification failed because the expected setting **`Build-jet`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/jenkins/jet/Jenkinsfile` and remediate the faulty directive so **`Build-jet`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
