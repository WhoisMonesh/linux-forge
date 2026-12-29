# [Change Request] Dovecot Mailbox Config: flow (dovecot)

Production change ticket **CR-6043** requires bringing **`Dovecot Mailbox Config: flow (dovecot)`** back into baseline compliance.

- **Target config:** `/etc/dovecot/conf.d/90-flow.conf`
- **Required state:** Must enforce **`namespace flow`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/dovecot/conf.d/90-flow.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
