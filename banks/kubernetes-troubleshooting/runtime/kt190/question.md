# Fix Service Selector Mismatch (api)

Service **`api-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-api.yaml` points to `wrong-label` instead of `api`.

Update the selector so it reads `app: api`.
