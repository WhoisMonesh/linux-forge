# Fix Service Selector Mismatch (boot)

Service **`boot-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-boot.yaml` points to `wrong-label` instead of `boot`.

Update the selector so it reads `app: boot`.
