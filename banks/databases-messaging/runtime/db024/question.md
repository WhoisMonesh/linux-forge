# [On-Call Handoff] PostgreSQL Tuning: erp (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **PostgreSQL Tuning: erp (postgres)** (`DB024`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postgresql/16/main/conf.d/erp.conf`
- **Goal:** Ensure **`max_connections = 200`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postgresql/16/main/conf.d/erp.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
