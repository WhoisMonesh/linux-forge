# Fix Service Selector Mismatch (hook)

Service **`hook-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-hook.yaml` points to `wrong-label` instead of `hook`.

Update the selector so it reads `app: hook`.
