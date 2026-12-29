# [Change Request] Samba Share Block: flag (smb)

Production change ticket **CR-8322** requires bringing **`Samba Share Block: flag (smb)`** back into baseline compliance.

- **Target config:** `/etc/samba/conf.d/flag.conf`
- **Required state:** Must enforce **`path = /srv/smb/flag`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/samba/conf.d/flag.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
