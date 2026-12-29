# [Change Request] OIDC Client Spec: chat (oidc)

Production change ticket **CR-8202** requires bringing **`OIDC Client Spec: chat (oidc)`** back into baseline compliance.

- **Target config:** `/etc/keycloak/clients/chat.json`
- **Required state:** Must enforce **`chat-app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keycloak/clients/chat.json` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
