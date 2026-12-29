# [Post-Deploy Regression] Jenkinsfile Pipeline for meadow

Following the latest release window, canary verification caught a regression on **Jenkinsfile Pipeline for meadow** (`CI107`).

- **Host / File:** `/opt/gitops/jenkins/meadow/Jenkinsfile`
- **Expected baseline:** **`Build-meadow`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/gitops/jenkins/meadow/Jenkinsfile` without replacing the entire file with a stub.
- Restore **`Build-meadow`** and confirm the configuration parses cleanly.
