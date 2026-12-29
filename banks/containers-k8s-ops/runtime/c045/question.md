# [On-Call Handoff] Compose Stack Definition: rabbit-mgmt

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: rabbit-mgmt** (`C045`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/rabbit-mgmt/docker-compose.yml`
- **Goal:** Ensure **`rabbit-mgmt:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/rabbit-mgmt/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
