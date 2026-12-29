# [Change Request] Postfix Transport Map: key (postfix)

Production change ticket **CR-5815** requires bringing **`Postfix Transport Map: key (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/key.cf`
- **Required state:** Must enforce **`key.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/key.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
