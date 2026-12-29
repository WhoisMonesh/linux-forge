# [On-Call Handoff] GitHub Actions Workflow: nightly-e2e

Previous on-call escalated **GitHub Actions Workflow: nightly-e2e** (`O061`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/nightly-e2e.yml`
- **Goal:** Ensure **`name: nightly-e2e`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/nightly-e2e.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
