# Fix Service Selector Mismatch (bak)

Service **`bak-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-bak.yaml` points to `wrong-label` instead of `bak`.

Update the selector so it reads `app: bak`.
