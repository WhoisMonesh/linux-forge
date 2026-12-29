# [Compliance Audit Finding] OIDC Client Spec: alert (oidc)

Internal security & reliability review raised finding **AUD-1367** for **OIDC Client Spec: alert (oidc)**.

- **Evidence path:** `/etc/keycloak/clients/alert.json`
- **Control requirement:** Configuration must explicitly enforce **`alert-app`**.

**Acceptance Criteria:**
- Audit `/etc/keycloak/clients/alert.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
