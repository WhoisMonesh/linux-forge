# Fix Service Selector Mismatch (file)

Service **`file-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-file.yaml` points to `wrong-label` instead of `file`.

Update the selector so it reads `app: file`.
