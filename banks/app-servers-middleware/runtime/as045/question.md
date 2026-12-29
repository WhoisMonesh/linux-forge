# [Compliance Audit Finding] Traefik Dynamic Router: assets (traefik)

Internal security & reliability review raised finding **AUD-9581** for **Traefik Dynamic Router: assets (traefik)**.

- **Evidence path:** `/etc/traefik/dynamic/assets.yml`
- **Control requirement:** Configuration must explicitly enforce **`8545`**.

**Acceptance Criteria:**
- Audit `/etc/traefik/dynamic/assets.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
