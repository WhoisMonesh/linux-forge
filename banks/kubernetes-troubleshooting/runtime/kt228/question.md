# Fix Service Selector Mismatch (geo)

Service **`geo-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-geo.yaml` points to `wrong-label` instead of `geo`.

Update the selector so it reads `app: geo`.
