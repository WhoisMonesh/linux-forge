# [On-Call Handoff] Compose Stack Definition: mysql-adminer

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: mysql-adminer** (`C047`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/mysql-adminer/docker-compose.yml`
- **Goal:** Ensure **`mysql-adminer:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/mysql-adminer/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
