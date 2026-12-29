# [On-Call Handoff] Jenkinsfile Pipeline for bridge

Previous on-call escalated **Jenkinsfile Pipeline for bridge** (`CI072`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/bridge/Jenkinsfile`
- **Goal:** Ensure **`Build-bridge`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/bridge/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
