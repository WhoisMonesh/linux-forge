# [Post-Deploy Regression] MySQL/MariaDB Tuning: images (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: images (mysql)** (`DB091`).

- **Host / File:** `/etc/mysql/mysql.conf.d/images.cnf`
- **Expected baseline:** **`# images`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/images.cnf` without replacing the entire file with a stub.
- Restore **`# images`** and confirm the configuration parses cleanly.
