# [Compliance Audit Finding] MySQL/MariaDB Tuning: invoice (mysql)

Internal security & reliability review raised finding **AUD-7597** for **MySQL/MariaDB Tuning: invoice (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/invoice.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# invoice`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/invoice.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
