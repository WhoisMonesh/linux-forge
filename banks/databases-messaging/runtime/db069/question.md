# [On-Call Handoff] MySQL/MariaDB Tuning: dashboard (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: dashboard (mysql)** (`DB069`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/dashboard.cnf`
- **Goal:** Ensure **`# dashboard`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/dashboard.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
