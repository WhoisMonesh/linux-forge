# [Compliance Audit Finding] MySQL/MariaDB Tuning: files (mysql)

Internal security & reliability review raised finding **AUD-7340** for **MySQL/MariaDB Tuning: files (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/files.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# files`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/files.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
