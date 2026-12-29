# [Post-Deploy Regression] GitLab CI Pipeline for peak

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for peak** (`CI060`).

- **Host / File:** `/opt/gitops/gitlab/peak/.gitlab-ci.yml`
- **Expected baseline:** **`test_peak:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/peak/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_peak:`** and confirm the configuration parses cleanly.
