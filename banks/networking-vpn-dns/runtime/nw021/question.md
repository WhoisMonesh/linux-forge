# [Compliance Audit Finding] BIND9 DNS Zone File for drift.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-3489** for **BIND9 DNS Zone File for drift.internal**.

- **Evidence path:** `/etc/bind/zones/db.drift.internal`
- **Control requirement:** Configuration must explicitly enforce **`10.50.21.10`**.

**Acceptance Criteria:**
- Audit `/etc/bind/zones/db.drift.internal`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
