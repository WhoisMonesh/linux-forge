# [Compliance Audit Finding] Terraform Module Call: waf_acl

Internal security & reliability review raised finding **AUD-2718** for **Terraform Module Call: waf_acl**.

- **Evidence path:** `/opt/terraform/modules/waf_acl/main.tf`
- **Control requirement:** Configuration must explicitly enforce **`module "waf_acl"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/modules/waf_acl/main.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
