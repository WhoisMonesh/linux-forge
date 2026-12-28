```bash
groupadd secops
useradd -m -s /bin/bash -G secops,sudo elena-sec
id elena-sec
```

**Root cause & fix:** The required account/group state for `Provision Security Analyst (elena-sec)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
