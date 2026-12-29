# [Post-Deploy Regression] GitLab CI Pipeline for mesh

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for mesh** (`CI049`).

- **Host / File:** `/opt/gitops/gitlab/mesh/.gitlab-ci.yml`
- **Expected baseline:** **`test_mesh:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/mesh/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_mesh:`** and confirm the configuration parses cleanly.
