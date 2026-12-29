# [On-Call Handoff] MySQL/MariaDB Tuning: forum (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: forum (mysql)** (`DB082`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/forum.cnf`
- **Goal:** Ensure **`# forum`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/forum.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
