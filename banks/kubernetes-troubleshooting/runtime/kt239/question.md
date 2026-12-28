# Fix Service Selector Mismatch (ing)

Service **`ing-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-ing.yaml` points to `wrong-label` instead of `ing`.

Update the selector so it reads `app: ing`.
