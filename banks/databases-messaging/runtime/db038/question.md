# [Change Request] PostgreSQL Tuning: helpdesk (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-1497** requires bringing **`PostgreSQL Tuning: helpdesk (postgres)`** back into baseline compliance.

- **Target config:** `/etc/postgresql/16/main/conf.d/helpdesk.conf`
- **Required state:** Must enforce **`max_connections = 200`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postgresql/16/main/conf.d/helpdesk.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
