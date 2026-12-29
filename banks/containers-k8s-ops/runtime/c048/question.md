# [On-Call Handoff] Compose Stack Definition: wordpress-mariadb

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: wordpress-mariadb** (`C048`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/wordpress-mariadb/docker-compose.yml`
- **Goal:** Ensure **`wordpress-mariadb:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/wordpress-mariadb/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
