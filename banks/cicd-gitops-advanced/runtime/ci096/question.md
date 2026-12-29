# [Post-Deploy Regression] Jenkinsfile Pipeline for iron

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for iron** (`CI096`).

- **Host / File:** `/opt/gitops/jenkins/iron/Jenkinsfile`
- **Expected baseline:** **`Build-iron`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/iron/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-iron`** and confirm the configuration parses cleanly.
