```bash
groupadd netops
useradd -m -s /bin/bash -G netops,docker dinesh-ops
id dinesh-ops
```

**Root cause & fix:** The required account/group state for `Provision Network Operator (dinesh-ops)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
