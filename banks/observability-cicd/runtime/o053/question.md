# [On-Call Handoff] GitHub Actions Workflow: terraform-plan

Previous on-call escalated **GitHub Actions Workflow: terraform-plan** (`O053`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cicd/.github/workflows/terraform-plan.yml`
- **Goal:** Ensure **`name: terraform-plan`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cicd/.github/workflows/terraform-plan.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
