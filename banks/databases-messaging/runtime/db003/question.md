# [On-Call Handoff] PostgreSQL Tuning: analytics (postgres)

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Previous on-call escalated **PostgreSQL Tuning: analytics (postgres)** (`DB003`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/postgresql/16/main/conf.d/analytics.conf`
- **Goal:** Ensure **`max_connections = 200`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/postgresql/16/main/conf.d/analytics.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
