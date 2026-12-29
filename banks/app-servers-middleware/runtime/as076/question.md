# [Compliance Audit Finding] Traefik Dynamic Router: graphql (traefik)

Internal security & reliability review raised finding **AUD-6458** for **Traefik Dynamic Router: graphql (traefik)**.

- **Evidence path:** `/etc/traefik/dynamic/graphql.yml`
- **Control requirement:** Configuration must explicitly enforce **`8576`**.

**Acceptance Criteria:**
- Audit `/etc/traefik/dynamic/graphql.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
