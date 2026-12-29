# [On-Call Handoff] MySQL/MariaDB Tuning: forms (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: forms (mysql)** (`DB081`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/forms.cnf`
- **Goal:** Ensure **`# forms`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/forms.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
