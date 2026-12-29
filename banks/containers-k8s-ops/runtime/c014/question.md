# [On-Call Handoff] Non-Root Dockerfile for postgres-ext

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Non-Root Dockerfile for postgres-ext** (`C014`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/dockerfiles/postgres-ext/Dockerfile`
- **Goal:** Ensure **`FROM postgres:16-alpine`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/dockerfiles/postgres-ext/Dockerfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
