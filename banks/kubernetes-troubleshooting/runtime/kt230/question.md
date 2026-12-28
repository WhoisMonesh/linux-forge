# Fix Service Selector Mismatch (gql)

Service **`gql-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-gql.yaml` points to `wrong-label` instead of `gql`.

Update the selector so it reads `app: gql`.
