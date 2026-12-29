# [On-Call Handoff] Compose Stack Definition: caddy-api

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: caddy-api** (`C049`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/caddy-api/docker-compose.yml`
- **Goal:** Ensure **`caddy-api:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/caddy-api/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
