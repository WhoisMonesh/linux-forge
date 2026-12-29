# [On-Call Handoff] MySQL/MariaDB Tuning: analytics (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **MySQL/MariaDB Tuning: analytics (mysql)** (`DB053`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/analytics.cnf`
- **Goal:** Ensure **`# analytics`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/analytics.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
