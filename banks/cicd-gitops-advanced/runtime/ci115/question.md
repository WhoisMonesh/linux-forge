# [Post-Deploy Regression] Jenkinsfile Pipeline for oasis

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for oasis** (`CI115`).

- **Host / File:** `/opt/gitops/jenkins/oasis/Jenkinsfile`
- **Expected baseline:** **`Build-oasis`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/oasis/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-oasis`** and confirm the configuration parses cleanly.
