# [On-Call Handoff] Jenkinsfile Pipeline for carbon

Previous on-call escalated **Jenkinsfile Pipeline for carbon** (`CI073`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/carbon/Jenkinsfile`
- **Goal:** Ensure **`Build-carbon`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/carbon/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
