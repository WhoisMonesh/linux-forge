```bash
groupadd kubeops
useradd -m -s /bin/bash -G kubeops,docker noah-k8s
id noah-k8s
```

**Root cause & fix:** The required account/group state for `Provision Kubernetes Node Operator (noah-k8s)` was not configured. Applying the command directly updates `/etc/passwd`/`/etc/group` cleanly with least-privilege defaults.
