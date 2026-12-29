# [Compliance Audit Finding] Terraform Module Call: cloudfront

Internal security & reliability review raised finding **AUD-1011** for **Terraform Module Call: cloudfront**.

- **Evidence path:** `/opt/terraform/modules/cloudfront/main.tf`
- **Control requirement:** Configuration must explicitly enforce **`module "cloudfront"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/modules/cloudfront/main.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
