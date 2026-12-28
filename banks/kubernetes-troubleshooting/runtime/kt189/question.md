# Fix Service Selector Mismatch (alert)

Service **`alert-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-alert.yaml` points to `wrong-label` instead of `alert`.

Update the selector so it reads `app: alert`.
