# Fix Service Selector Mismatch (bus)

Service **`bus-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-bus.yaml` points to `wrong-label` instead of `bus`.

Update the selector so it reads `app: bus`.
