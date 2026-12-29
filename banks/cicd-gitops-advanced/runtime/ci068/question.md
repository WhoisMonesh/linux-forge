# [Post-Deploy Regression] Jenkinsfile Pipeline for omega

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for omega** (`CI068`).

- **Host / File:** `/opt/gitops/jenkins/omega/Jenkinsfile`
- **Expected baseline:** **`Build-omega`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/omega/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-omega`** and confirm the configuration parses cleanly.
