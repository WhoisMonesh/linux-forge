# [Compliance Audit Finding] Terraform Resource: aws_launch_template.app

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-8352** for **Terraform Resource: aws_launch_template.app**.

- **Evidence path:** `/opt/terraform/resources/aws_launch_template_app.tf`
- **Control requirement:** Configuration must explicitly enforce **`resource "aws_launch_template" "app"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/resources/aws_launch_template_app.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
