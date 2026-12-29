# [Post-Deploy Regression] MySQL/MariaDB Tuning: chat (mysql)

Following the latest release window, canary verification caught a regression on **MySQL/MariaDB Tuning: chat (mysql)** (`DB064`).

- **Host / File:** `/etc/mysql/mysql.conf.d/chat.cnf`
- **Expected baseline:** **`# chat`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mysql/mysql.conf.d/chat.cnf` without replacing the entire file with a stub.
- Restore **`# chat`** and confirm the configuration parses cleanly.
