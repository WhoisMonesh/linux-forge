# Fix Service Selector Mismatch (hr)

Service **`hr-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-hr.yaml` points to `wrong-label` instead of `hr`.

Update the selector so it reads `app: hr`.
