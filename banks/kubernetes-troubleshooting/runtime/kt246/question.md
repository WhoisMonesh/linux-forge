# Fix Service Selector Mismatch (map)

Service **`map-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-map.yaml` points to `wrong-label` instead of `map`.

Update the selector so it reads `app: map`.
