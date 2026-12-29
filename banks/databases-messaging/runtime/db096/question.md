# [Compliance Audit Finding] MySQL/MariaDB Tuning: kiosk (mysql)

Internal security & reliability review raised finding **AUD-4723** for **MySQL/MariaDB Tuning: kiosk (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/kiosk.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# kiosk`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/kiosk.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
