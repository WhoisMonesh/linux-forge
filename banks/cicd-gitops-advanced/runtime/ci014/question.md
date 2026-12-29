# [Post-Deploy Regression] GitLab CI Pipeline for cedar

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for cedar** (`CI014`).

- **Host / File:** `/opt/gitops/gitlab/cedar/.gitlab-ci.yml`
- **Expected baseline:** **`test_cedar:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/cedar/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_cedar:`** and confirm the configuration parses cleanly.
