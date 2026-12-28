```bash
groupadd monitoring
useradd -r -s /usr/sbin/nologin -G monitoring meera-mon
id meera-mon
```

**Root cause & fix:** The required account/group state for `Provision Prometheus Exporter User (meera-mon)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
