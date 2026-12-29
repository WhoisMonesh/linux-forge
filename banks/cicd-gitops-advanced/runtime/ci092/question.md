# [Post-Deploy Regression] Jenkinsfile Pipeline for granite

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for granite** (`CI092`).

- **Host / File:** `/opt/gitops/jenkins/granite/Jenkinsfile`
- **Expected baseline:** **`Build-granite`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/granite/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-granite`** and confirm the configuration parses cleanly.
