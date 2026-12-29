# [Compliance Audit Finding] Cloudflare Tunnel Ingress: map (cf)

Internal security & reliability review raised finding **AUD-6048** for **Cloudflare Tunnel Ingress: map (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/map.yml`
- **Control requirement:** Configuration must explicitly enforce **`map.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/map.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
