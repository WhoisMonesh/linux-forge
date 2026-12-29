# [Compliance Audit Finding] Terraform Variable: domain_name (string)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-2458** for **Terraform Variable: domain_name (string)**.

- **Evidence path:** `/opt/terraform/vars/domain_name.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "domain_name"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/domain_name.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
