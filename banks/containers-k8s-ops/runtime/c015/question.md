# [Compliance Audit Finding] Non-Root Dockerfile for caddy-edge

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-8342** for **Non-Root Dockerfile for caddy-edge**.

- **Evidence path:** `/opt/dockerfiles/caddy-edge/Dockerfile`
- **Control requirement:** Configuration must explicitly enforce **`FROM caddy:2.8-alpine`**.

**Acceptance Criteria:**
- Audit `/opt/dockerfiles/caddy-edge/Dockerfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
