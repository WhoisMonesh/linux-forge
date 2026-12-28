```bash
usermod -L -s /usr/sbin/nologin ex-dev-07
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for ex-dev-07` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
