# [Change Request] Postfix Transport Map: fin (postfix)

Production change ticket **CR-7821** requires bringing **`Postfix Transport Map: fin (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/fin.cf`
- **Required state:** Must enforce **`fin.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/fin.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
