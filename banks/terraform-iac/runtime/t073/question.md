# [Compliance Audit Finding] Terraform Module Call: route53_zone

Internal security & reliability review raised finding **AUD-6062** for **Terraform Module Call: route53_zone**.

- **Evidence path:** `/opt/terraform/modules/route53_zone/main.tf`
- **Control requirement:** Configuration must explicitly enforce **`module "route53_zone"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/modules/route53_zone/main.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
