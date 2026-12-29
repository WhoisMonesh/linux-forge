# [Compliance Audit Finding] OIDC Client Spec: geo (oidc)

Internal security & reliability review raised finding **AUD-8960** for **OIDC Client Spec: geo (oidc)**.

- **Evidence path:** `/etc/keycloak/clients/geo.json`
- **Control requirement:** Configuration must explicitly enforce **`geo-app`**.

**Acceptance Criteria:**
- Audit `/etc/keycloak/clients/geo.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
