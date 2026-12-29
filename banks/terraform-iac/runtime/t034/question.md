# [Compliance Audit Finding] Terraform Variable: aws_region (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-6817** for **Terraform Variable: aws_region (string)**.

- **Evidence path:** `/opt/terraform/vars/aws_region.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "aws_region"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/aws_region.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
