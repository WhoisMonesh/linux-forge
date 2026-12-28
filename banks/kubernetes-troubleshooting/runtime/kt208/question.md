# Fix Service Selector Mismatch (cli)

Service **`cli-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-cli.yaml` points to `wrong-label` instead of `cli`.

Update the selector so it reads `app: cli`.
