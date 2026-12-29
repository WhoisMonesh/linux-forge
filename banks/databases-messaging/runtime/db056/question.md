# MySQL/MariaDB Tuning: audit (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Compliance scan reported a policy violation on **`MySQL/MariaDB Tuning: audit (mysql)`**. A full configuration file is already staged at **`/etc/mysql/mysql.conf.d/audit.cnf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/mysql/mysql.conf.d/audit.cnf` and remediate the misconfigured/drifted setting so that it enforces **`# audit`**.
- Preserve the rest of the existing file structure and verify the change before grading.
