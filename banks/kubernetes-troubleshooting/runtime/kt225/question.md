# Fix Service Selector Mismatch (flow)

Service **`flow-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-flow.yaml` points to `wrong-label` instead of `flow`.

Update the selector so it reads `app: flow`.
