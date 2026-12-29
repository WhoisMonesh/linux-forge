# [Compliance Audit Finding] Traefik Dynamic Router: hr (traefik)

Internal security & reliability review raised finding **AUD-3723** for **Traefik Dynamic Router: hr (traefik)**.

- **Evidence path:** `/etc/traefik/dynamic/hr.yml`
- **Control requirement:** Configuration must explicitly enforce **`8579`**.

**Acceptance Criteria:**
- Audit `/etc/traefik/dynamic/hr.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
