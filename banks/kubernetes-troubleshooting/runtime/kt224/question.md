# Fix Service Selector Mismatch (flag)

Service **`flag-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-flag.yaml` points to `wrong-label` instead of `flag`.

Update the selector so it reads `app: flag`.
