# Fix Service Selector Mismatch (ci)

Service **`ci-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-ci.yaml` points to `wrong-label` instead of `ci`.

Update the selector so it reads `app: ci`.
