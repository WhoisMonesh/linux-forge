# Fix Service Selector Mismatch (fw)

Service **`fw-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-fw.yaml` points to `wrong-label` instead of `fw`.

Update the selector so it reads `app: fw`.
