```bash
groupadd audit
useradd -m -s /bin/bash -G audit priya-aud
id priya-aud
```

**Root cause & fix:** The required account/group state for `Provision Compliance Auditor (priya-aud)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
