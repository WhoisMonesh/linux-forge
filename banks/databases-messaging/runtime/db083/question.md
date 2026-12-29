# [Post-Deploy Regression] MySQL/MariaDB Tuning: fraud (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: fraud (mysql)** (`DB083`).

- **Host / File:** `/etc/mysql/mysql.conf.d/fraud.cnf`
- **Expected baseline:** **`# fraud`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/fraud.cnf` without replacing the entire file with a stub.
- Restore **`# fraud`** and confirm the configuration parses cleanly.
