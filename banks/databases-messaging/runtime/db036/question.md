# [Change Request] PostgreSQL Tuning: graphql (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5317** requires bringing **`PostgreSQL Tuning: graphql (postgres)`** back into baseline compliance.

- **Target config:** `/etc/postgresql/16/main/conf.d/graphql.conf`
- **Required state:** Must enforce **`max_connections = 200`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postgresql/16/main/conf.d/graphql.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
