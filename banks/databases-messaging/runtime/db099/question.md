# [On-Call Handoff] MySQL/MariaDB Tuning: links (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: links (mysql)** (`DB099`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/links.cnf`
- **Goal:** Ensure **`# links`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/links.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
