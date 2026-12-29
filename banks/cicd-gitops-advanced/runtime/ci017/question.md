# [Post-Deploy Regression] GitLab CI Pipeline for cobalt

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for cobalt** (`CI017`).

- **Host / File:** `/opt/gitops/gitlab/cobalt/.gitlab-ci.yml`
- **Expected baseline:** **`test_cobalt:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/cobalt/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_cobalt:`** and confirm the configuration parses cleanly.
