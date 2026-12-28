```bash
groupadd platform
useradd -m -s /bin/bash -G platform,sudo alice-adm
id alice-adm
```

**Root cause & fix:** The required account/group state for `Provision Platform Administrator (alice-adm)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
