```bash
usermod -L -s /usr/sbin/nologin intern-04
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for intern-04` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
