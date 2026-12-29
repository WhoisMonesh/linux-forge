# [Compliance Audit Finding] Terraform Variable: dns_ttl (number)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-8586** for **Terraform Variable: dns_ttl (number)**.

- **Evidence path:** `/opt/terraform/vars/dns_ttl.tf`
- **Control requirement:** Configuration must explicitly enforce **`variable "dns_ttl"`**.

**Acceptance Criteria:**
- Audit `/opt/terraform/vars/dns_ttl.tf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
