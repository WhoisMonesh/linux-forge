# [On-Call Handoff] Non-Root Dockerfile for nats-broker

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Previous on-call escalated **Non-Root Dockerfile for nats-broker** (`C023`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/dockerfiles/nats-broker/Dockerfile`
- **Goal:** Ensure **`FROM nats:2.10-alpine`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/dockerfiles/nats-broker/Dockerfile` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
