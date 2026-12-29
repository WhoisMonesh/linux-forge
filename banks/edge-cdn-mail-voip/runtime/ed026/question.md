# [Change Request] Postfix Transport Map: cron (postfix)

Production change ticket **CR-6137** requires bringing **`Postfix Transport Map: cron (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/cron.cf`
- **Required state:** Must enforce **`cron.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/cron.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
