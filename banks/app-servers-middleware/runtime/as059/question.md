# [Compliance Audit Finding] Traefik Dynamic Router: dashboard (traefik)

Internal security & reliability review raised finding **AUD-5971** for **Traefik Dynamic Router: dashboard (traefik)**.

- **Evidence path:** `/etc/traefik/dynamic/dashboard.yml`
- **Control requirement:** Configuration must explicitly enforce **`8559`**.

**Acceptance Criteria:**
- Audit `/etc/traefik/dynamic/dashboard.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
