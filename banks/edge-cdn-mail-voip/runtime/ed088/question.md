# [Change Request] Dovecot Mailbox Config: cron (dovecot)

Production change ticket **CR-6186** requires bringing **`Dovecot Mailbox Config: cron (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-cron.conf`
- **Required state:** Must enforce **`namespace cron`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-cron.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
