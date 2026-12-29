# [Compliance Audit Finding] Cloudflare Tunnel Ingress: etl (cf)

Internal security & reliability review raised finding **AUD-2908** for **Cloudflare Tunnel Ingress: etl (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/etl.yml`
- **Control requirement:** Configuration must explicitly enforce **`etl.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/etl.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
