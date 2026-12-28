```bash
groupadd frontend
useradd -m -s /bin/bash -G frontend,www-data ines-web
id ines-web
```

**Root cause & fix:** The required account/group state for `Provision Frontend Release Manager (ines-web)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
