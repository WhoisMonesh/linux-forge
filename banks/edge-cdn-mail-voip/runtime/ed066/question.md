# [Change Request] Dovecot Mailbox Config: api (dovecot)

Production change ticket **CR-2073** requires bringing **`Dovecot Mailbox Config: api (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-api.conf`
- **Required state:** Must enforce **`namespace api`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-api.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
