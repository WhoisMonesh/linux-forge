# [Compliance Audit Finding] Caddy Reverse Proxy: graphql (caddy)

Internal security & reliability review raised finding **AUD-9721** for **Caddy Reverse Proxy: graphql (caddy)**.

- **Evidence path:** `/etc/caddy/sites/graphql.caddy`
- **Control requirement:** Configuration must explicitly enforce **`8616`**.

**Acceptance Criteria:**
- Audit `/etc/caddy/sites/graphql.caddy`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
