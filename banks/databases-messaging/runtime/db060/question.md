# [Compliance Audit Finding] MySQL/MariaDB Tuning: booking (mysql)

Internal security & reliability review raised finding **AUD-4198** for **MySQL/MariaDB Tuning: booking (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/booking.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# booking`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/booking.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
