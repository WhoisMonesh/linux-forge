# Fix Service Selector Mismatch (gw)

Service **`gw-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-gw.yaml` points to `wrong-label` instead of `gw`.

Update the selector so it reads `app: gw`.
