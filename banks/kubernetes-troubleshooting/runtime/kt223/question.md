# Fix Service Selector Mismatch (fin)

Service **`fin-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-fin.yaml` points to `wrong-label` instead of `fin`.

Update the selector so it reads `app: fin`.
