# [Change Request] Postfix Transport Map: docs (postfix)

Production change ticket **CR-5340** requires bringing **`Postfix Transport Map: docs (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/docs.cf`
- **Required state:** Must enforce **`docs.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/docs.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
