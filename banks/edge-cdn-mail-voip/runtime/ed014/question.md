# [Change Request] Postfix Transport Map: bus (postfix)

Production change ticket **CR-6310** requires bringing **`Postfix Transport Map: bus (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/bus.cf`
- **Required state:** Must enforce **`bus.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/bus.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
