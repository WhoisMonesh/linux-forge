# [On-Call Handoff] GitHub Actions Workflow: sbom-syft

Previous on-call escalated **GitHub Actions Workflow: sbom-syft** (`O060`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/sbom-syft.yml`
- **Goal:** Ensure **`name: sbom-syft`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/sbom-syft.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
