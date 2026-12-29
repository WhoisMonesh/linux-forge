# [Post-Deploy Regression] Jenkinsfile Pipeline for delta

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for delta** (`CI064`).

- **Host / File:** `/opt/gitops/jenkins/delta/Jenkinsfile`
- **Expected baseline:** **`Build-delta`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/delta/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-delta`** and confirm the configuration parses cleanly.
