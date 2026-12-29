# [On-Call Handoff] MySQL/MariaDB Tuning: cms (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: cms (mysql)** (`DB066`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/cms.cnf`
- **Goal:** Ensure **`# cms`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/cms.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
