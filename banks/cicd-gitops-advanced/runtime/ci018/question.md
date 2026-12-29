# [Post-Deploy Regression] GitLab CI Pipeline for comet

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for comet** (`CI018`).

- **Host / File:** `/opt/gitops/gitlab/comet/.gitlab-ci.yml`
- **Expected baseline:** **`test_comet:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/comet/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_comet:`** and confirm the configuration parses cleanly.
