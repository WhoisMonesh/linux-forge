# Fix Service Selector Mismatch (blob)

Service **`blob-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-blob.yaml` points to `wrong-label` instead of `blob`.

Update the selector so it reads `app: blob`.
