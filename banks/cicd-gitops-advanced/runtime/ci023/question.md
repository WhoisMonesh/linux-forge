# [Post-Deploy Regression] GitLab CI Pipeline for edge

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for edge** (`CI023`).

- **Host / File:** `/opt/gitops/gitlab/edge/.gitlab-ci.yml`
- **Expected baseline:** **`test_edge:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/edge/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_edge:`** and confirm the configuration parses cleanly.
