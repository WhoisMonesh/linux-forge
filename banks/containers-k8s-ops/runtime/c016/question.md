# [Change Request] Non-Root Dockerfile for traefik-gw

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Production change ticket **CR-5407** requires bringing **`Non-Root Dockerfile for traefik-gw`** back into baseline compliance.

- **Target config:** `/opt/dockerfiles/traefik-gw/Dockerfile`
- **Required state:** Must enforce **`FROM traefik:v3.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/dockerfiles/traefik-gw/Dockerfile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
