# [Compliance Audit Finding] Terraform Module Call: secrets_mgr

Internal security & reliability review raised finding **AUD-3819** for **Terraform Module Call: secrets_mgr**.

- **Evidence path:** `/opt/terraform/modules/secrets_mgr/main.tf`
- **Control requirement:** Configuration must explicitly enforce **`module "secrets_mgr"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/modules/secrets_mgr/main.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
