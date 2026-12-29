# [Change Request] PostgreSQL Tuning: billing (postgres)

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-7919** requires bringing **`PostgreSQL Tuning: billing (postgres)`** back into baseline compliance.

- **Target config:** `/etc/postgresql/16/main/conf.d/billing.conf`
- **Required state:** Must enforce **`max_connections = 200`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postgresql/16/main/conf.d/billing.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
