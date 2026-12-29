# [Compliance Audit Finding] Cloudflare Tunnel Ingress: ha (cf)

Internal security & reliability review raised finding **AUD-1851** for **Cloudflare Tunnel Ingress: ha (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/ha.yml`
- **Control requirement:** Configuration must explicitly enforce **`ha.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/ha.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
