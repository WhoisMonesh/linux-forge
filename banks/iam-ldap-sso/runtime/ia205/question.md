# [Compliance Audit Finding] OIDC Client Spec: cert (oidc)

Internal security & reliability review raised finding **AUD-9027** for **OIDC Client Spec: cert (oidc)**.

- **Evidence path:** `/etc/keycloak/clients/cert.json`
- **Control requirement:** Configuration must explicitly enforce **`cert-app`**.

**Acceptance Criteria:**
- Audit `/etc/keycloak/clients/cert.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
