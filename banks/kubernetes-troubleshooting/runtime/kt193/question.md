# Fix Service Selector Mismatch (auth)

Service **`auth-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-auth.yaml` points to `wrong-label` instead of `auth`.

Update the selector so it reads `app: auth`.
