# [On-Call Handoff] MySQL/MariaDB Tuning: events (mysql)

Previous on-call escalated **MySQL/MariaDB Tuning: events (mysql)** (`DB075`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/events.cnf`
- **Goal:** Ensure **`# events`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/events.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
