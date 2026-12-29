# [On-Call Handoff] Terraform Module Call: alb

Previous on-call escalated **Terraform Module Call: alb** (`T065`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/modules/alb/main.tf`
- **Goal:** Ensure **`module "alb"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/modules/alb/main.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
