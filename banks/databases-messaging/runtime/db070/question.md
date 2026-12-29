# [Compliance Audit Finding] MySQL/MariaDB Tuning: data (mysql)

Internal security & reliability review raised finding **AUD-1086** for **MySQL/MariaDB Tuning: data (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/data.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# data`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/data.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
