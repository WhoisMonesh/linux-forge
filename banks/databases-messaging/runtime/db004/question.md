# [Compliance Audit Finding] PostgreSQL Tuning: api (postgres)

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Internal security & reliability review raised finding **AUD-1542** for **PostgreSQL Tuning: api (postgres)**.

- **Evidence path:** `/etc/postgresql/16/main/conf.d/api.conf`
- **Control requirement:** Configuration must explicitly enforce **`max_connections = 200`**.

**Acceptance Criteria:**
- Audit `/etc/postgresql/16/main/conf.d/api.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
