# [Change Request] MySQL/MariaDB Tuning: billing (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-1131** requires bringing **`MySQL/MariaDB Tuning: billing (mysql)`** back into baseline compliance.

- **Target config:** `/etc/mysql/mysql.conf.d/billing.cnf`
- **Required state:** Must enforce **`# billing`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/mysql/mysql.conf.d/billing.cnf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
