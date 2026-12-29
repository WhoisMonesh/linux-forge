# [Change Request] Postfix Transport Map: hook (postfix)

Production change ticket **CR-6509** requires bringing **`Postfix Transport Map: hook (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/hook.cf`
- **Required state:** Must enforce **`hook.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/hook.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
