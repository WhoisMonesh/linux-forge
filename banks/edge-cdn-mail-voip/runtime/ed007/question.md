# [Change Request] Postfix Transport Map: auth (postfix)

Production change ticket **CR-3473** requires bringing **`Postfix Transport Map: auth (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/auth.cf`
- **Required state:** Must enforce **`auth.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/auth.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
