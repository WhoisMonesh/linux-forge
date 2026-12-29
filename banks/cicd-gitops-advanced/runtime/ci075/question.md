# [SEV-2 Alert] Jenkinsfile Pipeline for cipher

Automated health checks flagged **Jenkinsfile Pipeline for cipher** (`CI075`) after a routine config audit.

- **Affected file:** `/opt/gitops/jenkins/cipher/Jenkinsfile`
- **Symptom:** Service compliance verification failed because the expected setting **`Build-cipher`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/jenkins/cipher/Jenkinsfile` and remediate the faulty directive so **`Build-cipher`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
