# [Post-Deploy Regression] GitLab CI Pipeline for iron

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for iron** (`CI036`).

- **Host / File:** `/opt/gitops/gitlab/iron/.gitlab-ci.yml`
- **Expected baseline:** **`test_iron:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/iron/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_iron:`** and confirm the configuration parses cleanly.
