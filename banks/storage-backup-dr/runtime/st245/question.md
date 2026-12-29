# [Change Request] Samba Share Block: mail (smb)

Production change ticket **CR-7371** requires bringing **`Samba Share Block: mail (smb)`** back into baseline compliance.

- **Target config:** `/etc/samba/conf.d/mail.conf`
- **Required state:** Must enforce **`path = /srv/smb/mail`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/samba/conf.d/mail.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
