# [Compliance Audit Finding] Terraform Variable: spot_enabled (bool)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-5636** for **Terraform Variable: spot_enabled (bool)**.

- **Evidence path:** `/opt/terraform/vars/spot_enabled.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "spot_enabled"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/spot_enabled.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
