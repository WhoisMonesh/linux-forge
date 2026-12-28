```bash
groupadd mlops
useradd -m -s /bin/bash -G mlops,docker grace-ml
id grace-ml
```

**Root cause & fix:** The required account/group state for `Provision MLOps Engineer (grace-ml)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
