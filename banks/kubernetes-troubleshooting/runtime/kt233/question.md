# Fix Service Selector Mismatch (ha)

Service **`ha-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-ha.yaml` points to `wrong-label` instead of `ha`.

Update the selector so it reads `app: ha`.
