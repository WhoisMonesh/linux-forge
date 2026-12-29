# [On-Call Handoff] Terraform Module Call: nat_gateway

Previous on-call escalated **Terraform Module Call: nat_gateway** (`T072`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/modules/nat_gateway/main.tf`
- **Goal:** Ensure **`module "nat_gateway"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/modules/nat_gateway/main.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
