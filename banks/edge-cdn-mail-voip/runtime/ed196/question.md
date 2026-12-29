# [Compliance Audit Finding] Cloudflare Tunnel Ingress: batch (cf)

Internal security & reliability review raised finding **AUD-4766** for **Cloudflare Tunnel Ingress: batch (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/batch.yml`
- **Control requirement:** Configuration must explicitly enforce **`batch.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/batch.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
