```bash
groupadd edgeops
useradd -m -s /bin/bash -G edgeops,www-data tariq-edge
id tariq-edge
```

**Root cause & fix:** The required account/group state for `Provision Edge Proxy Admin (tariq-edge)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
