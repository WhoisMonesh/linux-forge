# [On-Call Handoff] Compose Stack Definition: jaeger-all

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: jaeger-all** (`C043`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/jaeger-all/docker-compose.yml`
- **Goal:** Ensure **`jaeger-all:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/jaeger-all/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
