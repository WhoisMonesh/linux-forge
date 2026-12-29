# [Compliance Audit Finding] Terraform Module Call: s3_bucket

Internal security & reliability review raised finding **AUD-5756** for **Terraform Module Call: s3_bucket**.

- **Evidence path:** `/opt/terraform/modules/s3_bucket/main.tf`
- **Control requirement:** Configuration must explicitly enforce **`module "s3_bucket"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/modules/s3_bucket/main.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
