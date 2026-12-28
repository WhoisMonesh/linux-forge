# Fix Service Selector Mismatch (cdn)

Service **`cdn-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-cdn.yaml` points to `wrong-label` instead of `cdn`.

Update the selector so it reads `app: cdn`.
