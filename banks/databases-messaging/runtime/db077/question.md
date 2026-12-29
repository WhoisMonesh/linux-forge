# [Compliance Audit Finding] MySQL/MariaDB Tuning: feed (mysql)

Internal security & reliability review raised finding **AUD-3123** for **MySQL/MariaDB Tuning: feed (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/feed.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# feed`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/feed.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
