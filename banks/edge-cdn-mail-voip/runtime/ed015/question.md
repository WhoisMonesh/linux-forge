# [Change Request] Postfix Transport Map: cache (postfix)

Production change ticket **CR-1095** requires bringing **`Postfix Transport Map: cache (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/cache.cf`
- **Required state:** Must enforce **`cache.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/cache.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
