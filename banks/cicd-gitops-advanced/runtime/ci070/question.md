# [SEV-2 Alert] Jenkinsfile Pipeline for atlas

Automated health checks flagged **Jenkinsfile Pipeline for atlas** (`CI070`) after a routine config audit.

- **Affected file:** `/opt/gitops/jenkins/atlas/Jenkinsfile`
- **Symptom:** Service compliance verification failed because the expected setting **`Build-atlas`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/jenkins/atlas/Jenkinsfile` and remediate the faulty directive so **`Build-atlas`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
