# [On-Call Handoff] Jenkinsfile Pipeline for beacon

Previous on-call escalated **Jenkinsfile Pipeline for beacon** (`CI071`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/beacon/Jenkinsfile`
- **Goal:** Ensure **`Build-beacon`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/beacon/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
