```bash
groupadd dba
useradd -m -s /bin/bash -G dba,sudo chloe-dba
id chloe-dba
```

**Root cause & fix:** The required account/group state for `Provision Database Administrator (chloe-dba)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
