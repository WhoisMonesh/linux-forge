# [Compliance Audit Finding] MySQL/MariaDB Tuning: checkout (mysql)

Internal security & reliability review raised finding **AUD-4422** for **MySQL/MariaDB Tuning: checkout (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/checkout.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# checkout`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/checkout.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
