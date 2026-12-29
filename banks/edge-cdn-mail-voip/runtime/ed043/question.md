# [Change Request] Postfix Transport Map: git (postfix)

Production change ticket **CR-9734** requires bringing **`Postfix Transport Map: git (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/git.cf`
- **Required state:** Must enforce **`git.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/git.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
