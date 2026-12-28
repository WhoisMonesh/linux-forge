# Fix Service Selector Mismatch (exp)

Service **`exp-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-exp.yaml` points to `wrong-label` instead of `exp`.

Update the selector so it reads `app: exp`.
