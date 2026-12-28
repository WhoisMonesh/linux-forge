```bash
groupadd sre
useradd -m -s /bin/bash -G sre,sudo bruno-sre
id bruno-sre
```

**Root cause & fix:** The required account/group state for `Provision Site Reliability Engineer (bruno-sre)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
