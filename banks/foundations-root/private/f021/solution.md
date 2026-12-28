```bash
groupadd logging
useradd -r -s /usr/sbin/nologin -G logging uma-log
id uma-log
```

**Root cause & fix:** The required account/group state for `Provision Log Shipper Account (uma-log)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
