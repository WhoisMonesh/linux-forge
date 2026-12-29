# [Change Request] PostgreSQL Tuning: checkout (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-2888** requires bringing **`PostgreSQL Tuning: checkout (postgres)`** back into baseline compliance.

- **Target config:** `/etc/postgresql/16/main/conf.d/checkout.conf`
- **Required state:** Must enforce **`max_connections = 200`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postgresql/16/main/conf.d/checkout.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
