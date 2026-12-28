# Fix Service Selector Mismatch (fed)

Service **`fed-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-fed.yaml` points to `wrong-label` instead of `fed`.

Update the selector so it reads `app: fed`.
