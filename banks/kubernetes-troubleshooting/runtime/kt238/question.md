# Fix Service Selector Mismatch (img)

Service **`img-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-img.yaml` points to `wrong-label` instead of `img`.

Update the selector so it reads `app: img`.
