# Fix Service Selector Mismatch (core)

Service **`core-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-core.yaml` points to `wrong-label` instead of `core`.

Update the selector so it reads `app: core`.
