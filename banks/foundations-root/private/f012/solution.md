```bash
groupadd backups
useradd -r -s /usr/sbin/nologin -G backups liam-bkp
id liam-bkp
```

**Root cause & fix:** The required account/group state for `Provision Backup Agent Service Account (liam-bkp)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
