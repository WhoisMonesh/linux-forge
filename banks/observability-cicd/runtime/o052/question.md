# [On-Call Handoff] GitHub Actions Workflow: trivy-scan

Previous on-call escalated **GitHub Actions Workflow: trivy-scan** (`O052`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/trivy-scan.yml`
- **Goal:** Ensure **`name: trivy-scan`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/trivy-scan.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
