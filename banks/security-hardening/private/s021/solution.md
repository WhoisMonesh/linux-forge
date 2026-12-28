```bash
usermod -L -s /usr/sbin/nologin anon-pull
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for anon-pull` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
