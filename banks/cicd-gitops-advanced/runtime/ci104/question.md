# [Post-Deploy Regression] Jenkinsfile Pipeline for lens

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for lens** (`CI104`).

- **Host / File:** `/opt/gitops/jenkins/lens/Jenkinsfile`
- **Expected baseline:** **`Build-lens`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/lens/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-lens`** and confirm the configuration parses cleanly.
