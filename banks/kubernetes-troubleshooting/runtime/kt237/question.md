# Fix Service Selector Mismatch (idx)

Service **`idx-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-idx.yaml` points to `wrong-label` instead of `idx`.

Update the selector so it reads `app: idx`.
