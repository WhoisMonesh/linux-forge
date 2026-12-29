# [SEV-2 Alert] MySQL/MariaDB Tuning: inventory (mysql)

Automated health checks flagged **MySQL/MariaDB Tuning: inventory (mysql)** (`DB093`) after a routine config audit.

- **Affected file:** `/etc/mysql/mysql.conf.d/inventory.cnf`
- **Symptom:** Service compliance verification failed because the expected setting **`# inventory`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mysql/mysql.conf.d/inventory.cnf` and remediate the faulty directive so **`# inventory`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
