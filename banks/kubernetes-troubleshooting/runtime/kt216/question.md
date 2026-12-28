# Fix Service Selector Mismatch (docs)

Service **`docs-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-docs.yaml` points to `wrong-label` instead of `docs`.

Update the selector so it reads `app: docs`.
