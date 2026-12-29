# [On-Call Handoff] GitLab CI Pipeline for apex

Previous on-call escalated **GitLab CI Pipeline for apex** (`CI009`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/gitlab/apex/.gitlab-ci.yml`
- **Goal:** Ensure **`test_apex:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/gitlab/apex/.gitlab-ci.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
