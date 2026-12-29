# [Compliance Audit Finding] Traefik Dynamic Router: billing (traefik)

Internal security & reliability review raised finding **AUD-2985** for **Traefik Dynamic Router: billing (traefik)**.

- **Evidence path:** `/etc/traefik/dynamic/billing.yml`
- **Control requirement:** Configuration must explicitly enforce **`8548`**.

**Acceptance Criteria:**
- Audit `/etc/traefik/dynamic/billing.yml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
