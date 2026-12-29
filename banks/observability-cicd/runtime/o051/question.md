# [On-Call Handoff] GitHub Actions Workflow: docker-buildx

Previous on-call escalated **GitHub Actions Workflow: docker-buildx** (`O051`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/docker-buildx.yml`
- **Goal:** Ensure **`name: docker-buildx`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/docker-buildx.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
