# [Compliance Audit Finding] OIDC Client Spec: acct (oidc)

Internal security & reliability review raised finding **AUD-2815** for **OIDC Client Spec: acct (oidc)**.

- **Evidence path:** `/etc/keycloak/clients/acct.json`
- **Control requirement:** Configuration must explicitly enforce **`acct-app`**.

**Acceptance Criteria:**
- Audit `/etc/keycloak/clients/acct.json`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
