# [Compliance Audit Finding] Terraform Variable: redis_node_type (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-7414** for **Terraform Variable: redis_node_type (string)**.

- **Evidence path:** `/opt/terraform/vars/redis_node_type.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "redis_node_type"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/redis_node_type.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
