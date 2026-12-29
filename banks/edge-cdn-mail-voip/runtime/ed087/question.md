# [Change Request] Dovecot Mailbox Config: crm (dovecot)

Production change ticket **CR-4538** requires bringing **`Dovecot Mailbox Config: crm (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-crm.conf`
- **Required state:** Must enforce **`namespace crm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-crm.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
