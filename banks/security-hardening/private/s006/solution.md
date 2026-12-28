```bash
usermod -L -s /usr/sbin/nologin contractor-06
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for contractor-06` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
