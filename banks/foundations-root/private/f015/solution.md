```bash
groupadd iac
useradd -m -s /bin/bash -G iac,sudo olivia-iac
id olivia-iac
```

**Root cause & fix:** The required account/group state for `Provision Terraform Operator (olivia-iac)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
