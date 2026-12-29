# [Compliance Audit Finding] BIND9 DNS Zone File for origin.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-5039** for **BIND9 DNS Zone File for origin.internal**.

- **Evidence path:** `/etc/bind/zones/db.origin.internal`
- **Control requirement:** Configuration must explicitly enforce **`10.50.58.10`**.

**Acceptance Criteria:**
- Audit `/etc/bind/zones/db.origin.internal`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
