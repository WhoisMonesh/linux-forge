# [Compliance Audit Finding] Terraform Variable: alb_idle_timeout (number)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-1535** for **Terraform Variable: alb_idle_timeout (number)**.

- **Evidence path:** `/opt/terraform/vars/alb_idle_timeout.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "alb_idle_timeout"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/alb_idle_timeout.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
