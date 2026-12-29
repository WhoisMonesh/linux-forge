# [On-Call Handoff] GitLab CI Pipeline for core

Previous on-call escalated **GitLab CI Pipeline for core** (`CI019`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/gitlab/core/.gitlab-ci.yml`
- **Goal:** Ensure **`test_core:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/gitlab/core/.gitlab-ci.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
