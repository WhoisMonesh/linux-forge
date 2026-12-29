# [Change Request] Dovecot Mailbox Config: cli (dovecot)

Production change ticket **CR-5772** requires bringing **`Dovecot Mailbox Config: cli (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-cli.conf`
- **Required state:** Must enforce **`namespace cli`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-cli.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
