# [Compliance Audit Finding] OIDC Client Spec: edge (oidc)

Internal security & reliability review raised finding **AUD-5672** for **OIDC Client Spec: edge (oidc)**.

- **Evidence path:** `/etc/keycloak/clients/edge.json`
- **Control requirement:** Configuration must explicitly enforce **`edge-app`**.

**Acceptance Criteria:**
- Audit `/etc/keycloak/clients/edge.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
