# Fix Service Selector Mismatch (data)

Service **`data-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-data.yaml` points to `wrong-label` instead of `data`.

Update the selector so it reads `app: data`.
