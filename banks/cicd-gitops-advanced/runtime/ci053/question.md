# [Post-Deploy Regression] GitLab CI Pipeline for node

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for node** (`CI053`).

- **Host / File:** `/opt/gitops/gitlab/node/.gitlab-ci.yml`
- **Expected baseline:** **`test_node:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/node/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_node:`** and confirm the configuration parses cleanly.
