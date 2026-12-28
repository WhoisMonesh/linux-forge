```bash
usermod -L -s /usr/sbin/nologin stale-rel
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for stale-rel` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
