# [Compliance Audit Finding] Cloudflare Tunnel Ingress: app (cf)

Internal security & reliability review raised finding **AUD-1313** for **Cloudflare Tunnel Ingress: app (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/app.yml`
- **Control requirement:** Configuration must explicitly enforce **`app.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/app.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
