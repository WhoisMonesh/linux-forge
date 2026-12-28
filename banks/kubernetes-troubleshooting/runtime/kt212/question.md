# Fix Service Selector Mismatch (cron)

Service **`cron-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-cron.yaml` points to `wrong-label` instead of `cron`.

Update the selector so it reads `app: cron`.
