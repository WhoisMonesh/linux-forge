# [On-Call Handoff] MySQL/MariaDB Tuning: api (mysql)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **MySQL/MariaDB Tuning: api (mysql)** (`DB054`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/mysql/mysql.conf.d/api.cnf`
- **Goal:** Ensure **`# api`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/mysql/mysql.conf.d/api.cnf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
