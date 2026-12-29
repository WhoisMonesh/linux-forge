# [Change Request] OIDC Client Spec: grpc (oidc)

Production change ticket **CR-7888** requires bringing **`OIDC Client Spec: grpc (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/grpc.json`
- **Required state:** Must enforce **`grpc-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/grpc.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
