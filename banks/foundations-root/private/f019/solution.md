```bash
groupadd pki
useradd -r -s /usr/sbin/nologin -G pki sofia-tls
id sofia-tls
```

**Root cause & fix:** The required account/group state for `Provision Certbot Renewal Daemon (sofia-tls)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
