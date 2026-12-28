```bash
usermod -L -s /usr/sbin/nologin temp-audit
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for temp-audit` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
