# [SEV-2 Alert] GitLab CI Pipeline for jade

Automated health checks flagged **GitLab CI Pipeline for jade** (`CI037`) after a routine config audit.

- **Affected file:** `/opt/gitops/gitlab/jade/.gitlab-ci.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`test_jade:`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/gitops/gitlab/jade/.gitlab-ci.yml` and remediate the faulty directive so **`test_jade:`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
