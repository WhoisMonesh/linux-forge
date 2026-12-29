# [Compliance Audit Finding] Caddy Reverse Proxy: crm (caddy)

Internal security & reliability review raised finding **AUD-2322** for **Caddy Reverse Proxy: crm (caddy)**.

- **Evidence path:** `/etc/caddy/sites/crm.caddy`
- **Control requirement:** Configuration must explicitly enforce **`8598`**.

**Acceptance Criteria:**
- Audit `/etc/caddy/sites/crm.caddy`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
