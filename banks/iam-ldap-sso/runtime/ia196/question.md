# [Change Request] OIDC Client Spec: batch (oidc)

Production change ticket **CR-6908** requires bringing **`OIDC Client Spec: batch (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/batch.json`
- **Required state:** Must enforce **`batch-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/batch.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
