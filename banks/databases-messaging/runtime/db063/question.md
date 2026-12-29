# [Compliance Audit Finding] MySQL/MariaDB Tuning: cdn (mysql)

Internal security & reliability review raised finding **AUD-5333** for **MySQL/MariaDB Tuning: cdn (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/cdn.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# cdn`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/cdn.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
