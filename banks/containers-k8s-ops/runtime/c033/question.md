# [On-Call Handoff] Compose Stack Definition: vault-consul

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: vault-consul** (`C033`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/vault-consul/docker-compose.yml`
- **Goal:** Ensure **`vault-consul:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/vault-consul/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
