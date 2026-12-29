# [On-Call Handoff] Terraform Module Call: eks

Previous on-call escalated **Terraform Module Call: eks** (`T062`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/modules/eks/main.tf`
- **Goal:** Ensure **`module "eks"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/modules/eks/main.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
