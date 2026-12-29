# [On-Call Handoff] Non-Root Dockerfile for grafana-custom

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Non-Root Dockerfile for grafana-custom** (`C012`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/dockerfiles/grafana-custom/Dockerfile`
- **Goal:** Ensure **`FROM grafana/grafana:11.2.0`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/dockerfiles/grafana-custom/Dockerfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
