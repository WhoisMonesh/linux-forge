# [Compliance Audit Finding] Terraform Resource: aws_kms_key.data

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-7876** for **Terraform Resource: aws_kms_key.data**.

- **Evidence path:** `/opt/terraform/resources/aws_kms_key_data.tf`
- **Control requirement:** Configuration must explicitly enforce **`resource "aws_kms_key" "data"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/resources/aws_kms_key_data.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
