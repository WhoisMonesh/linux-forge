# Fix Service Selector Mismatch (cache)

Service **`cache-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-cache.yaml` points to `wrong-label` instead of `cache`.

Update the selector so it reads `app: cache`.
