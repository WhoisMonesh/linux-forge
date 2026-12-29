# [SEV-2 Alert] GitLab CI Pipeline for bridge

Automated health checks flagged **GitLab CI Pipeline for bridge** (`CI012`) after a routine config audit.

- **Affected file:** `/opt/gitops/gitlab/bridge/.gitlab-ci.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`test_bridge:`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/gitlab/bridge/.gitlab-ci.yml` and remediate the faulty directive so **`test_bridge:`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
