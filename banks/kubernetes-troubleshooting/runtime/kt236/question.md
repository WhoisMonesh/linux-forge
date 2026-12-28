# Fix Service Selector Mismatch (iam)

Service **`iam-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-iam.yaml` points to `wrong-label` instead of `iam`.

Update the selector so it reads `app: iam`.
