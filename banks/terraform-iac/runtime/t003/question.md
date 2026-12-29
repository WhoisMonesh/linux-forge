# [Compliance Audit Finding] Terraform Resource: aws_subnet.private_a

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-4255** for **Terraform Resource: aws_subnet.private_a**.

- **Evidence path:** `/opt/terraform/resources/aws_subnet_private_a.tf`
- **Control requirement:** Configuration must explicitly enforce **`resource "aws_subnet" "private_a"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/resources/aws_subnet_private_a.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
