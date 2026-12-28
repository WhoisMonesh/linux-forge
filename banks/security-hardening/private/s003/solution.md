```bash
usermod -L -s /usr/sbin/nologin trial-03
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for trial-03` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
