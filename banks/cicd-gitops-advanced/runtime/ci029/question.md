# [Post-Deploy Regression] GitLab CI Pipeline for frost

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for frost** (`CI029`).

- **Host / File:** `/opt/gitops/gitlab/frost/.gitlab-ci.yml`
- **Expected baseline:** **`test_frost:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/frost/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_frost:`** and confirm the configuration parses cleanly.
