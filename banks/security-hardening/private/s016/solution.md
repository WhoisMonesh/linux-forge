```bash
usermod -L -s /usr/sbin/nologin test-bot1
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for test-bot1` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
