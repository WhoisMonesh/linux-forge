# [On-Call Handoff] Jenkinsfile Pipeline for lattice

Previous on-call escalated **Jenkinsfile Pipeline for lattice** (`CI102`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/lattice/Jenkinsfile`
- **Goal:** Ensure **`Build-lattice`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/lattice/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
