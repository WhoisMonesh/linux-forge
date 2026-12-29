# [Post-Deploy Regression] MySQL/MariaDB Tuning: catalog (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: catalog (mysql)** (`DB062`).

- **Host / File:** `/etc/mysql/mysql.conf.d/catalog.cnf`
- **Expected baseline:** **`# catalog`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/catalog.cnf` without replacing the entire file with a stub.
- Restore **`# catalog`** and confirm the configuration parses cleanly.
