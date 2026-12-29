# [Change Request] PostgreSQL Tuning: feed (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-1809** requires bringing **`PostgreSQL Tuning: feed (postgres)`** back into baseline compliance.

- **Target config:** `/etc/postgresql/16/main/conf.d/feed.conf`
- **Required state:** Must enforce **`max_connections = 200`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postgresql/16/main/conf.d/feed.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
