# [Change Request] Samba Share Block: db (smb)

Production change ticket **CR-4659** requires bringing **`Samba Share Block: db (smb)`** back into baseline compliance.

- **Target config:** `/etc/samba/conf.d/db.conf`
- **Required state:** Must enforce **`path = /srv/smb/db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/samba/conf.d/db.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
