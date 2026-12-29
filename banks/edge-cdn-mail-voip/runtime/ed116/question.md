# [Change Request] Dovecot Mailbox Config: inv (dovecot)

Production change ticket **CR-9338** requires bringing **`Dovecot Mailbox Config: inv (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-inv.conf`
- **Required state:** Must enforce **`namespace inv`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-inv.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
