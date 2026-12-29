# [On-Call Handoff] Compose Stack Definition: sonar-db

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: sonar-db** (`C038`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/sonar-db/docker-compose.yml`
- **Goal:** Ensure **`sonar-db:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/sonar-db/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
