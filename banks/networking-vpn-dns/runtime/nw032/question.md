# [Compliance Audit Finding] BIND9 DNS Zone File for granite.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-6726** for **BIND9 DNS Zone File for granite.internal**.

- **Evidence path:** `/etc/bind/zones/db.granite.internal`
- **Control requirement:** Configuration must explicitly enforce **`10.50.32.10`**.

**Acceptance Criteria:**
- Audit `/etc/bind/zones/db.granite.internal`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
