# Fix Service Selector Mismatch (arch)

Service **`arch-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-arch.yaml` points to `wrong-label` instead of `arch`.

Update the selector so it reads `app: arch`.
