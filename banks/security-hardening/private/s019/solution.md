```bash
usermod -L -s /usr/sbin/nologin shared-ops
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for shared-ops` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
