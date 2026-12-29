# [Change Request] Postfix Transport Map: mesh (postfix)

Production change ticket **CR-8990** requires bringing **`Postfix Transport Map: mesh (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/mesh.cf`
- **Required state:** Must enforce **`mesh.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/mesh.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
