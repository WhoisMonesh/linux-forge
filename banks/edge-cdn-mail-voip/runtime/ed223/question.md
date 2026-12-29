# [Compliance Audit Finding] Cloudflare Tunnel Ingress: fin (cf)

Internal security & reliability review raised finding **AUD-2089** for **Cloudflare Tunnel Ingress: fin (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/fin.yml`
- **Control requirement:** Configuration must explicitly enforce **`fin.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/fin.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
