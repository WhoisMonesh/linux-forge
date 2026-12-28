# Fix Service Selector Mismatch (calc)

Service **`calc-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-calc.yaml` points to `wrong-label` instead of `calc`.

Update the selector so it reads `app: calc`.
