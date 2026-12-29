# [Change Request] Postfix Transport Map: blob (postfix)

Production change ticket **CR-8100** requires bringing **`Postfix Transport Map: blob (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/blob.cf`
- **Required state:** Must enforce **`blob.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/blob.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
