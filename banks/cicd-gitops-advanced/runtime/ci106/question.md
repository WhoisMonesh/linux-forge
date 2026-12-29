# [On-Call Handoff] Jenkinsfile Pipeline for matrix

Previous on-call escalated **Jenkinsfile Pipeline for matrix** (`CI106`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/matrix/Jenkinsfile`
- **Goal:** Ensure **`Build-matrix`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/matrix/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
