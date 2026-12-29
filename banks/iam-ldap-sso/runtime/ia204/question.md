# [Change Request] OIDC Client Spec: cdn (oidc)

Production change ticket **CR-6114** requires bringing **`OIDC Client Spec: cdn (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/cdn.json`
- **Required state:** Must enforce **`cdn-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/cdn.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
