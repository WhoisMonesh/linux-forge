# [Post-Deploy Regression] Jenkinsfile Pipeline for alpha

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for alpha** (`CI061`).

- **Host / File:** `/opt/gitops/jenkins/alpha/Jenkinsfile`
- **Expected baseline:** **`Build-alpha`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/alpha/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-alpha`** and confirm the configuration parses cleanly.
