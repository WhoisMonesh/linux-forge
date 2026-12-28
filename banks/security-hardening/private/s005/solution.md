```bash
usermod -L -s /usr/sbin/nologin vendor-05
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for vendor-05` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
