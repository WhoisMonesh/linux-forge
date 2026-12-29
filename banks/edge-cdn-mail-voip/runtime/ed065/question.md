# [Change Request] Dovecot Mailbox Config: alert (dovecot)

Production change ticket **CR-1969** requires bringing **`Dovecot Mailbox Config: alert (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-alert.conf`
- **Required state:** Must enforce **`namespace alert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-alert.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
