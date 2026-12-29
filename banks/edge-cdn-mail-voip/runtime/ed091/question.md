# [Change Request] Dovecot Mailbox Config: dns (dovecot)

Production change ticket **CR-5211** requires bringing **`Dovecot Mailbox Config: dns (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-dns.conf`
- **Required state:** Must enforce **`namespace dns`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-dns.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
