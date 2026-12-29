# [Post-Deploy Regression] MySQL/MariaDB Tuning: geo (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: geo (mysql)** (`DB085`).

- **Host / File:** `/etc/mysql/mysql.conf.d/geo.cnf`
- **Expected baseline:** **`# geo`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/geo.cnf` without replacing the entire file with a stub.
- Restore **`# geo`** and confirm the configuration parses cleanly.
