# [Post-Deploy Regression] GitLab CI Pipeline for lattice

Following the latest release window, canary verification caught a regression on **GitLab CI Pipeline for lattice** (`CI042`).

- **Host / File:** `/opt/gitops/gitlab/lattice/.gitlab-ci.yml`
- **Expected baseline:** **`test_lattice:`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/gitlab/lattice/.gitlab-ci.yml` without replacing the entire file with a stub.
- Restore **`test_lattice:`** and confirm the configuration parses cleanly.
