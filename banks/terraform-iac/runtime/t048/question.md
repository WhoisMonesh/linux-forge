# [Compliance Audit Finding] Terraform Variable: owner_team (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-2647** for **Terraform Variable: owner_team (string)**.

- **Evidence path:** `/opt/terraform/vars/owner_team.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "owner_team"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/owner_team.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
