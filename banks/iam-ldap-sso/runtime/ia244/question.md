# [Change Request] OIDC Client Spec: log (oidc)

Production change ticket **CR-7884** requires bringing **`OIDC Client Spec: log (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/log.json`
- **Required state:** Must enforce **`log-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/log.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
