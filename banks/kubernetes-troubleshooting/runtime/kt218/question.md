# Fix Service Selector Mismatch (etl)

Service **`etl-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-etl.yaml` points to `wrong-label` instead of `etl`.

Update the selector so it reads `app: etl`.
