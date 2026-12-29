# [Compliance Audit Finding] OIDC Client Spec: db (oidc)

Internal security & reliability review raised finding **AUD-6431** for **OIDC Client Spec: db (oidc)**.

- **Evidence path:** `/etc/keycloak/clients/db.json`
- **Control requirement:** Configuration must explicitly enforce **`db-app`**.

**Acceptance Criteria:**
- Audit `/etc/keycloak/clients/db.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
