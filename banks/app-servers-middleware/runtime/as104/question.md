# [Compliance Audit Finding] Caddy Reverse Proxy: erp (caddy)

Internal security & reliability review raised finding **AUD-6626** for **Caddy Reverse Proxy: erp (caddy)**.

- **Evidence path:** `/etc/caddy/sites/erp.caddy`
- **Control requirement:** Configuration must explicitly enforce **`8604`**.

**Acceptance Criteria:**
- Audit `/etc/caddy/sites/erp.caddy`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
