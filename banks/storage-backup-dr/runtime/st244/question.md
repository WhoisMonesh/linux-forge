# [Change Request] Samba Share Block: log (smb)

Production change ticket **CR-6672** requires bringing **`Samba Share Block: log (smb)`** back into baseline compliance.

- **Target config:** `/etc/samba/conf.d/log.conf`
- **Required state:** Must enforce **`path = /srv/smb/log`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/samba/conf.d/log.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
