# Fix Service Selector Mismatch (evt)

Service **`evt-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-evt.yaml` points to `wrong-label` instead of `evt`.

Update the selector so it reads `app: evt`.
