# [Post-Deploy Regression] MySQL/MariaDB Tuning: admin (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: admin (mysql)** (`DB052`).

- **Host / File:** `/etc/mysql/mysql.conf.d/admin.cnf`
- **Expected baseline:** **`# admin`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/admin.cnf` without replacing the entire file with a stub.
- Restore **`# admin`** and confirm the configuration parses cleanly.
