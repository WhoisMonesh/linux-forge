```bash
groupadd quality
useradd -m -s /bin/bash -G quality jacob-qa
id jacob-qa
```

**Root cause & fix:** The required account/group state for `Provision QA Automation Engineer (jacob-qa)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
