# [Post-Deploy Regression] GitLab CI Pipeline for nexus

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for nexus** (`CI051`).

- **Host / File:** `/opt/gitops/gitlab/nexus/.gitlab-ci.yml`
- **Expected baseline:** **`test_nexus:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/nexus/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_nexus:`** and confirm the configuration parses cleanly.
