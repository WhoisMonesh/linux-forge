# [SEV-2 Alert] Jenkinsfile Pipeline for frost

Automated health checks flagged **Jenkinsfile Pipeline for frost** (`CI089`) after a routine config audit.

- **Affected file:** `/opt/gitops/jenkins/frost/Jenkinsfile`
- **Symptom:** Service compliance verification failed because the expected setting **`Build-frost`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/jenkins/frost/Jenkinsfile` and remediate the faulty directive so **`Build-frost`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
