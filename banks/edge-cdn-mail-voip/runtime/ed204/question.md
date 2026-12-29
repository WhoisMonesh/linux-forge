# [Compliance Audit Finding] Cloudflare Tunnel Ingress: cdn (cf)

Internal security & reliability review raised finding **AUD-1121** for **Cloudflare Tunnel Ingress: cdn (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/cdn.yml`
- **Control requirement:** Configuration must explicitly enforce **`cdn.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/cdn.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
