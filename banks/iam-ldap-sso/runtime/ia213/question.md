# [Compliance Audit Finding] OIDC Client Spec: data (oidc)

Internal security & reliability review raised finding **AUD-4156** for **OIDC Client Spec: data (oidc)**.

- **Evidence path:** `/etc/keycloak/clients/data.json`
- **Control requirement:** Configuration must explicitly enforce **`data-app`**.

**Acceptance Criteria:**
- Audit `/etc/keycloak/clients/data.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
