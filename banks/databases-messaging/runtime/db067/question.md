# [SEV-2 Alert] MySQL/MariaDB Tuning: config (mysql)

Automated health checks flagged **MySQL/MariaDB Tuning: config (mysql)** (`DB067`) after a routine config audit.

- **Affected file:** `/etc/mysql/mysql.conf.d/config.cnf`
- **Symptom:** Service compliance verification failed because the expected setting **`# config`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/mysql/mysql.conf.d/config.cnf` and remediate the faulty directive so **`# config`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
