```bash
groupadd caching
useradd -r -s /usr/sbin/nologin -G caching xavier-cache
id xavier-cache
```

**Root cause & fix:** The required account/group state for `Provision Redis Cache Service User (xavier-cache)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
