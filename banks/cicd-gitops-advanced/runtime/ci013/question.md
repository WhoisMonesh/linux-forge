# [Post-Deploy Regression] GitLab CI Pipeline for carbon

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for carbon** (`CI013`).

- **Host / File:** `/opt/gitops/gitlab/carbon/.gitlab-ci.yml`
- **Expected baseline:** **`test_carbon:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/carbon/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_carbon:`** and confirm the configuration parses cleanly.
