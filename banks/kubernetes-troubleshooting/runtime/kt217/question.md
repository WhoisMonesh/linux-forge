# Fix Service Selector Mismatch (edge)

Service **`edge-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-edge.yaml` points to `wrong-label` instead of `edge`.

Update the selector so it reads `app: edge`.
