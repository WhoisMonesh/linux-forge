# [Change Request] OIDC Client Spec: hr (oidc)

Production change ticket **CR-3147** requires bringing **`OIDC Client Spec: hr (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/hr.json`
- **Required state:** Must enforce **`hr-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/hr.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
