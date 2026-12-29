# [Compliance Audit Finding] Caddy Reverse Proxy: gateway (caddy)

Internal security & reliability review raised finding **AUD-1610** for **Caddy Reverse Proxy: gateway (caddy)**.

- **Evidence path:** `/etc/caddy/sites/gateway.caddy`
- **Control requirement:** Configuration must explicitly enforce **`8614`**.

**Acceptance Criteria:**
- Audit `/etc/caddy/sites/gateway.caddy`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
