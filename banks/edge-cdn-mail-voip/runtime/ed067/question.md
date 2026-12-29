# [Change Request] Dovecot Mailbox Config: app (dovecot)

Production change ticket **CR-1969** requires bringing **`Dovecot Mailbox Config: app (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-app.conf`
- **Required state:** Must enforce **`namespace app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-app.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
