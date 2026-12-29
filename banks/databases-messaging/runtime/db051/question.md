# [Post-Deploy Regression] MySQL/MariaDB Tuning: accounts (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: accounts (mysql)** (`DB051`).

- **Host / File:** `/etc/mysql/mysql.conf.d/accounts.cnf`
- **Expected baseline:** **`# accounts`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/accounts.cnf` without replacing the entire file with a stub.
- Restore **`# accounts`** and confirm the configuration parses cleanly.
