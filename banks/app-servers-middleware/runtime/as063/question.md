# [Compliance Audit Finding] Traefik Dynamic Router: email (traefik)

Internal security & reliability review raised finding **AUD-3198** for **Traefik Dynamic Router: email (traefik)**.

- **Evidence path:** `/etc/traefik/dynamic/email.yml`
- **Control requirement:** Configuration must explicitly enforce **`8563`**.

**Acceptance Criteria:**
- Audit `/etc/traefik/dynamic/email.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
