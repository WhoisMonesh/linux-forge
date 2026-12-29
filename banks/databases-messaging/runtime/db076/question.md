# [Compliance Audit Finding] MySQL/MariaDB Tuning: export (mysql)

Internal security & reliability review raised finding **AUD-5210** for **MySQL/MariaDB Tuning: export (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/export.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# export`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/export.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
