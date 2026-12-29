# [On-Call Handoff] GitHub Actions Workflow: python-pytest

Previous on-call escalated **GitHub Actions Workflow: python-pytest** (`O048`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/python-pytest.yml`
- **Goal:** Ensure **`name: python-pytest`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/python-pytest.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
