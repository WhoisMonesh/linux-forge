# [Post-Deploy Regression] MySQL/MariaDB Tuning: gateway (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: gateway (mysql)** (`DB084`).

- **Host / File:** `/etc/mysql/mysql.conf.d/gateway.cnf`
- **Expected baseline:** **`# gateway`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/gateway.cnf` without replacing the entire file with a stub.
- Restore **`# gateway`** and confirm the configuration parses cleanly.
