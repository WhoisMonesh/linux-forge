# [Change Request] OIDC Client Spec: app (oidc)

Production change ticket **CR-7442** requires bringing **`OIDC Client Spec: app (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/app.json`
- **Required state:** Must enforce **`app-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/app.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
