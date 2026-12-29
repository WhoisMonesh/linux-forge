# [Post-Deploy Regression] GitLab CI Pipeline for legacy

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for legacy** (`CI043`).

- **Host / File:** `/opt/gitops/gitlab/legacy/.gitlab-ci.yml`
- **Expected baseline:** **`test_legacy:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/legacy/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_legacy:`** and confirm the configuration parses cleanly.
