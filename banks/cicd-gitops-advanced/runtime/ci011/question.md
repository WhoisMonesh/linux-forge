# [Post-Deploy Regression] GitLab CI Pipeline for beacon

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for beacon** (`CI011`).

- **Host / File:** `/opt/gitops/gitlab/beacon/.gitlab-ci.yml`
- **Expected baseline:** **`test_beacon:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/beacon/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_beacon:`** and confirm the configuration parses cleanly.
