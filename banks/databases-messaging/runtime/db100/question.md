# [Compliance Audit Finding] MySQL/MariaDB Tuning: loyalty (mysql)

Internal security & reliability review raised finding **AUD-7982** for **MySQL/MariaDB Tuning: loyalty (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/loyalty.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# loyalty`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/loyalty.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
