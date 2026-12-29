# [Compliance Audit Finding] Terraform Resource: aws_ecr_repository.api

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-4853** for **Terraform Resource: aws_ecr_repository.api**.

- **Evidence path:** `/opt/terraform/resources/aws_ecr_repository_api.tf`
- **Control requirement:** Configuration must explicitly enforce **`resource "aws_ecr_repository" "api"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/resources/aws_ecr_repository_api.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
