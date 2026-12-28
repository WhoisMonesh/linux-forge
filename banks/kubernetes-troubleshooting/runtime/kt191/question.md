# Fix Service Selector Mismatch (app)

Service **`app-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-app.yaml` points to `wrong-label` instead of `app`.

Update the selector so it reads `app: app`.
