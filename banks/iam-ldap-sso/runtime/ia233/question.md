# [Change Request] OIDC Client Spec: ha (oidc)

Production change ticket **CR-8860** requires bringing **`OIDC Client Spec: ha (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/ha.json`
- **Required state:** Must enforce **`ha-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/ha.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
