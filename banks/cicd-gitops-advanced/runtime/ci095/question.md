# [On-Call Handoff] Jenkinsfile Pipeline for horizon

Previous on-call escalated **Jenkinsfile Pipeline for horizon** (`CI095`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/horizon/Jenkinsfile`
- **Goal:** Ensure **`Build-horizon`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/horizon/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
