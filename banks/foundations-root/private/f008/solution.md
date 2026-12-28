```bash
groupadd cicd
useradd -r -s /usr/sbin/nologin -G cicd hiro-ci
id hiro-ci
```

**Root cause & fix:** The required account/group state for `Provision CI Runner Service Account (hiro-ci)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
