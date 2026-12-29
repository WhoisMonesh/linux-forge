# [Change Request] PostgreSQL Tuning: ledger (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-8014** requires bringing **`PostgreSQL Tuning: ledger (postgres)`** back into baseline compliance.

- **Target config:** `/etc/postgresql/16/main/conf.d/ledger.conf`
- **Required state:** Must enforce **`max_connections = 200`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postgresql/16/main/conf.d/ledger.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
