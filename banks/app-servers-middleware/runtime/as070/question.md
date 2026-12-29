# [Compliance Audit Finding] Traefik Dynamic Router: flags (traefik)

Internal security & reliability review raised finding **AUD-6587** for **Traefik Dynamic Router: flags (traefik)**.

- **Evidence path:** `/etc/traefik/dynamic/flags.yml`
- **Control requirement:** Configuration must explicitly enforce **`8570`**.

**Acceptance Criteria:**
- Audit `/etc/traefik/dynamic/flags.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
