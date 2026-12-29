# [Post-Deploy Regression] MySQL/MariaDB Tuning: grpc (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: grpc (mysql)** (`DB087`).

- **Host / File:** `/etc/mysql/mysql.conf.d/grpc.cnf`
- **Expected baseline:** **`# grpc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/grpc.cnf` without replacing the entire file with a stub.
- Restore **`# grpc`** and confirm the configuration parses cleanly.
