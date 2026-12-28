# Fix Service Selector Mismatch (mesh)

Service **`mesh-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-mesh.yaml` points to `wrong-label` instead of `mesh`.

Update the selector so it reads `app: mesh`.
