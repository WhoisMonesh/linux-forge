# [On-Call Handoff] GitHub Actions Workflow: terraform-apply

Previous on-call escalated **GitHub Actions Workflow: terraform-apply** (`O054`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/terraform-apply.yml`
- **Goal:** Ensure **`name: terraform-apply`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/terraform-apply.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
