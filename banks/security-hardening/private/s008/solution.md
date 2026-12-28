```bash
usermod -L -s /usr/sbin/nologin ex-ops-08
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for ex-ops-08` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
