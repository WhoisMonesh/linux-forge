```bash
groupadd gitops
useradd -m -s /bin/bash -G gitops,docker vikas-git
id vikas-git
```

**Root cause & fix:** The required account/group state for `Provision GitOps Controller User (vikas-git)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
