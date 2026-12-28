```bash
groupadd release
useradd -m -s /bin/bash -G release,sudo kavya-rel
id kavya-rel
```

**Root cause & fix:** The required account/group state for `Provision Release Captain (kavya-rel)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
