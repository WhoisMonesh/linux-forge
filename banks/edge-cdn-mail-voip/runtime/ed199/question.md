# [Compliance Audit Finding] Cloudflare Tunnel Ingress: boot (cf)

Internal security & reliability review raised finding **AUD-3711** for **Cloudflare Tunnel Ingress: boot (cf)**.

- **Evidence path:** `/etc/cloudflared/conf.d/boot.yml`
- **Control requirement:** Configuration must explicitly enforce **`boot.edge.example.com`**.

**Acceptance Criteria:**
- Audit `/etc/cloudflared/conf.d/boot.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
