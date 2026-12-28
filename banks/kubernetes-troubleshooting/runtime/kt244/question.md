# Fix Service Selector Mismatch (log)

Service **`log-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-log.yaml` points to `wrong-label` instead of `log`.

Update the selector so it reads `app: log`.
