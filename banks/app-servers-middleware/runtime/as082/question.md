# [Compliance Audit Finding] Caddy Reverse Proxy: admin (caddy)

Internal security & reliability review raised finding **AUD-5594** for **Caddy Reverse Proxy: admin (caddy)**.

- **Evidence path:** `/etc/caddy/sites/admin.caddy`
- **Control requirement:** Configuration must explicitly enforce **`8582`**.

**Acceptance Criteria:**
- Audit `/etc/caddy/sites/admin.caddy`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
