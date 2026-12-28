```bash
usermod -L -s /usr/sbin/nologin guest-01
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for guest-01` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
