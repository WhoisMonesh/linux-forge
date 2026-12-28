```bash
groupadd backend
useradd -m -s /bin/bash -G backend,docker farid-dev
id farid-dev
```

**Root cause & fix:** The required account/group state for `Provision Backend Developer (farid-dev)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
