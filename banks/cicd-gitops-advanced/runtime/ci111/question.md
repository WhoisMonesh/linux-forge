# [On-Call Handoff] Jenkinsfile Pipeline for nexus

Previous on-call escalated **Jenkinsfile Pipeline for nexus** (`CI111`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/gitops/jenkins/nexus/Jenkinsfile`
- **Goal:** Ensure **`Build-nexus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/gitops/jenkins/nexus/Jenkinsfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
