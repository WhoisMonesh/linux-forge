# [Change Request] Dovecot Mailbox Config: auth (dovecot)

Production change ticket **CR-6545** requires bringing **`Dovecot Mailbox Config: auth (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-auth.conf`
- **Required state:** Must enforce **`namespace auth`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-auth.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
