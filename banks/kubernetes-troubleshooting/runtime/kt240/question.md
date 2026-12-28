# Fix Service Selector Mismatch (inv)

Service **`inv-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-inv.yaml` points to `wrong-label` instead of `inv`.

Update the selector so it reads `app: inv`.
