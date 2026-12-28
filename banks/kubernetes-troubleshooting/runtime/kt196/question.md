# Fix Service Selector Mismatch (batch)

Service **`batch-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-batch.yaml` points to `wrong-label` instead of `batch`.

Update the selector so it reads `app: batch`.
