# [On-Call Handoff] Compose Stack Definition: gitlab-runner

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Compose Stack Definition: gitlab-runner** (`C035`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/compose/gitlab-runner/docker-compose.yml`
- **Goal:** Ensure **`gitlab-runner:`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/compose/gitlab-runner/docker-compose.yml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
