# [On-Call Handoff] Terraform Module Call: kms_key

Previous on-call escalated **Terraform Module Call: kms_key** (`T068`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/terraform/modules/kms_key/main.tf`
- **Goal:** Ensure **`module "kms_key"`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/terraform/modules/kms_key/main.tf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
