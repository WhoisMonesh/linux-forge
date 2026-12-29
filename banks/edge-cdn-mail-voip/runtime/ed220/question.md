# [Compliance Audit Finding] Cloudflare Tunnel Ingress: exp (cf)

Internal security & reliability review raised finding **AUD-1066** for **Cloudflare Tunnel Ingress: exp (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/exp.yml`
- **Control requirement:** Configuration must explicitly enforce **`exp.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/exp.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
