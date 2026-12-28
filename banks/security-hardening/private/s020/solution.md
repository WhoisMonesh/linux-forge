```bash
usermod -L -s /usr/sbin/nologin shared-admin
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for shared-admin` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
