# [Change Request] OIDC Client Spec: auto (oidc)

Production change ticket **CR-7851** requires bringing **`OIDC Client Spec: auto (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/auto.json`
- **Required state:** Must enforce **`auto-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/auto.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
