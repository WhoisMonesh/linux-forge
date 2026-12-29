# [Change Request] Samba Share Block: boot (smb)

Production change ticket **CR-8352** requires bringing **`Samba Share Block: boot (smb)`** back into baseline compliance.

- **Target config:** `/etc/samba/conf.d/boot.conf`
- **Required state:** Must enforce **`path = /srv/smb/boot`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/samba/conf.d/boot.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
