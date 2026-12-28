# Fix Service Selector Mismatch (meta)

Service **`meta-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-meta.yaml` points to `wrong-label` instead of `meta`.

Update the selector so it reads `app: meta`.
