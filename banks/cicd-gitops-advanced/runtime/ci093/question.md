# [SEV-2 Alert] Jenkinsfile Pipeline for harbor

Automated health checks flagged **Jenkinsfile Pipeline for harbor** (`CI093`) after a routine config audit.

- **Affected file:** `/opt/gitops/jenkins/harbor/Jenkinsfile`
- **Symptom:** Service compliance verification failed because the expected setting **`Build-harbor`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/jenkins/harbor/Jenkinsfile` and remediate the faulty directive so **`Build-harbor`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
