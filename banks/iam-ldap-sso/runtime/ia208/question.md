# [Change Request] OIDC Client Spec: cli (oidc)

Production change ticket **CR-1500** requires bringing **`OIDC Client Spec: cli (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/cli.json`
- **Required state:** Must enforce **`cli-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/cli.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
