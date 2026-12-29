# [Compliance Audit Finding] Non-Root Dockerfile for memcached

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-3819** for **Non-Root Dockerfile for memcached**.

- **Evidence path:** `/opt/dockerfiles/memcached/Dockerfile`
- **Control requirement:** Configuration must explicitly enforce **`FROM memcached:1.6-alpine`**.

**Acceptance Criteria:**
- Audit `/opt/dockerfiles/memcached/Dockerfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
