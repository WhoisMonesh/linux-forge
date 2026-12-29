# [Compliance Audit Finding] Non-Root Dockerfile for envoy-proxy

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Internal security & reliability review raised finding **AUD-5259** for **Non-Root Dockerfile for envoy-proxy**.

- **Evidence path:** `/opt/dockerfiles/envoy-proxy/Dockerfile`
- **Control requirement:** Configuration must explicitly enforce **`FROM envoyproxy/envoy:v1.31`**.

**Acceptance Criteria:**
- Audit `/opt/dockerfiles/envoy-proxy/Dockerfile`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
