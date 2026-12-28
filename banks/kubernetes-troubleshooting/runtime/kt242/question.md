# Fix Service Selector Mismatch (key)

Service **`key-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-key.yaml` points to `wrong-label` instead of `key`.

Update the selector so it reads `app: key`.
