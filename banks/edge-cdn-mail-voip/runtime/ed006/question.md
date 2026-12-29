# [Change Request] Postfix Transport Map: arch (postfix)

Production change ticket **CR-7769** requires bringing **`Postfix Transport Map: arch (postfix)`** back into baseline compliance.

- **Target config:** `/etc/postfix/maps/arch.cf`
- **Required state:** Must enforce **`arch.corp.internal`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/postfix/maps/arch.cf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
