# [Post-Deploy Regression] MySQL/MariaDB Tuning: ingest (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: ingest (mysql)** (`DB092`).

- **Host / File:** `/etc/mysql/mysql.conf.d/ingest.cnf`
- **Expected baseline:** **`# ingest`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/ingest.cnf` without replacing the entire file with a stub.
- Restore **`# ingest`** and confirm the configuration parses cleanly.
