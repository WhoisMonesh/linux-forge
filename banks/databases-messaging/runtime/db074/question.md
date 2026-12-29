# [On-Call Handoff] MySQL/MariaDB Tuning: erp (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: erp (mysql)** (`DB074`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/erp.cnf`
- **Goal:** Ensure **`# erp`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/erp.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
