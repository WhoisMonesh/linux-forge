# [Change Request] Samba Share Block: ha (smb)

Production change ticket **CR-4742** requires bringing **`Samba Share Block: ha (smb)`** back into baseline compliance.

- **Target config:** `/etc/samba/conf.d/ha.conf`
- **Required state:** Must enforce **`path = /srv/smb/ha`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/samba/conf.d/ha.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
