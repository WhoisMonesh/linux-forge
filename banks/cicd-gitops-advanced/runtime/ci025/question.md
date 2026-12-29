# [Post-Deploy Regression] GitLab CI Pipeline for falcon

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for falcon** (`CI025`).

- **Host / File:** `/opt/gitops/gitlab/falcon/.gitlab-ci.yml`
- **Expected baseline:** **`test_falcon:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/falcon/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_falcon:`** and confirm the configuration parses cleanly.
