# [Compliance Audit Finding] MySQL/MariaDB Tuning: booking (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-4198** for **MySQL/MariaDB Tuning: booking (mysql)**.

- **Evidence path:** `/etc/mysql/mysql.conf.d/booking.cnf`
- **Control requirement:** Configuration must explicitly enforce **`# booking`**.

**Acceptance Criteria:**
- Audit `/etc/mysql/mysql.conf.d/booking.cnf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
