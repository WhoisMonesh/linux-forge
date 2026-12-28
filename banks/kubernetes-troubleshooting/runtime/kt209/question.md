# Fix Service Selector Mismatch (cms)

Service **`cms-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-cms.yaml` points to `wrong-label` instead of `cms`.

Update the selector so it reads `app: cms`.
