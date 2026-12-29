# [On-Call Handoff] Non-Root Dockerfile for redis-custom

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Non-Root Dockerfile for redis-custom** (`C013`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/dockerfiles/redis-custom/Dockerfile`
- **Goal:** Ensure **`FROM redis:7-alpine`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/dockerfiles/redis-custom/Dockerfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
