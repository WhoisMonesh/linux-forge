# [Post-Deploy Regression] Jenkinsfile Pipeline for beta

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for beta** (`CI062`).

- **Host / File:** `/opt/gitops/jenkins/beta/Jenkinsfile`
- **Expected baseline:** **`Build-beta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/beta/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-beta`** and confirm the configuration parses cleanly.
