# [Compliance Audit Finding] PostgreSQL Tuning: invoice (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-7935** for **PostgreSQL Tuning: invoice (postgres)**.

- **Evidence path:** `/etc/postgresql/16/main/conf.d/invoice.conf`
- **Control requirement:** Configuration must explicitly enforce **`max_connections = 200`**.

**Acceptance Criteria:**
- Audit `/etc/postgresql/16/main/conf.d/invoice.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
