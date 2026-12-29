# [On-Call Handoff] GitHub Actions Workflow: ansible-lint

Previous on-call escalated **GitHub Actions Workflow: ansible-lint** (`O055`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/ansible-lint.yml`
- **Goal:** Ensure **`name: ansible-lint`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/ansible-lint.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
