# [Post-Deploy Regression] GitLab CI Pipeline for cloud

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for cloud** (`CI016`).

- **Host / File:** `/opt/gitops/gitlab/cloud/.gitlab-ci.yml`
- **Expected baseline:** **`test_cloud:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/cloud/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_cloud:`** and confirm the configuration parses cleanly.
