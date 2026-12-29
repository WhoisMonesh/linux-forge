# [Change Request] Dovecot Mailbox Config: grpc (dovecot)

Production change ticket **CR-1712** requires bringing **`Dovecot Mailbox Config: grpc (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-grpc.conf`
- **Required state:** Must enforce **`namespace grpc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-grpc.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
