# Fix Service Selector Mismatch (auto)

Service **`auto-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-auto.yaml` points to `wrong-label` instead of `auto`.

Update the selector so it reads `app: auto`.
