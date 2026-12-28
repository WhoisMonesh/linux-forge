```bash
groupadd support
useradd -m -s /bin/bash -G support quinn-sup
id quinn-sup
```

**Root cause & fix:** The required account/group state for `Provision Tier-2 Support Engineer (quinn-sup)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
