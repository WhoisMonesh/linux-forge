# [Post-Deploy Regression] Jenkinsfile Pipeline for oxide

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for oxide** (`CI119`).

- **Host / File:** `/opt/gitops/jenkins/oxide/Jenkinsfile`
- **Expected baseline:** **`Build-oxide`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/oxide/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-oxide`** and confirm the configuration parses cleanly.
