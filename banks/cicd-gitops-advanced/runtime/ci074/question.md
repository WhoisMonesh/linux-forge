# [Post-Deploy Regression] Jenkinsfile Pipeline for cedar

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for cedar** (`CI074`).

- **Host / File:** `/opt/gitops/jenkins/cedar/Jenkinsfile`
- **Expected baseline:** **`Build-cedar`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/cedar/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-cedar`** and confirm the configuration parses cleanly.
