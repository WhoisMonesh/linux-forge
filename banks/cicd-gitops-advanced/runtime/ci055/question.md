# [Post-Deploy Regression] GitLab CI Pipeline for oasis

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for oasis** (`CI055`).

- **Host / File:** `/opt/gitops/gitlab/oasis/.gitlab-ci.yml`
- **Expected baseline:** **`test_oasis:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/oasis/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_oasis:`** and confirm the configuration parses cleanly.
