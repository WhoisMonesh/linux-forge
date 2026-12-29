# [On-Call Handoff] GitLab CI Pipeline for nimbus

Previous on-call escalated **GitLab CI Pipeline for nimbus** (`CI052`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/gitlab/nimbus/.gitlab-ci.yml`
- **Goal:** Ensure **`test_nimbus:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/gitlab/nimbus/.gitlab-ci.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
