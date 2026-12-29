# [Compliance Audit Finding] Terraform Resource: aws_ecs_cluster.apps

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-7535** for **Terraform Resource: aws_ecs_cluster.apps**.

- **Evidence path:** `/opt/terraform/resources/aws_ecs_cluster_apps.tf`
- **Control requirement:** Configuration must explicitly enforce **`resource "aws_ecs_cluster" "apps"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/resources/aws_ecs_cluster_apps.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
