```bash
usermod -L -s /usr/sbin/nologin demo-02
```

**Root cause & fix:** The required account/group state for `Lock & Disable Login for demo-02` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
