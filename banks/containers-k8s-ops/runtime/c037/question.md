# [On-Call Handoff] Compose Stack Definition: jenkins-agent

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: jenkins-agent** (`C037`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/jenkins-agent/docker-compose.yml`
- **Goal:** Ensure **`jenkins-agent:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/jenkins-agent/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
