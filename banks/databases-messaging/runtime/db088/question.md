# [On-Call Handoff] MySQL/MariaDB Tuning: helpdesk (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: helpdesk (mysql)** (`DB088`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/helpdesk.cnf`
- **Goal:** Ensure **`# helpdesk`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/helpdesk.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
