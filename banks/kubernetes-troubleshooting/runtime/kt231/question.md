# Fix Service Selector Mismatch (grpc)

Service **`grpc-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-grpc.yaml` points to `wrong-label` instead of `grpc`.

Update the selector so it reads `app: grpc`.
