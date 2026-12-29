# [Change Request] SSSD Domain Profile: mail (sssd)

Production change ticket **CR-9770** requires bringing **`SSSD Domain Profile: mail (sssd)`** back into baseline compliance.

- **Target config:** `/etc/sssd/conf.d/mail.conf`
- **Required state:** Must enforce **`[domain/mail.internal]`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/sssd/conf.d/mail.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
