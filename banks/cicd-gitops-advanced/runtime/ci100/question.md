# [On-Call Handoff] Jenkinsfile Pipeline for kite

Previous on-call escalated **Jenkinsfile Pipeline for kite** (`CI100`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/kite/Jenkinsfile`
- **Goal:** Ensure **`Build-kite`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/kite/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
