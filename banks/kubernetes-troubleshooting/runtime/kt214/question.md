# Fix Service Selector Mismatch (db)

Service **`db-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-db.yaml` points to `wrong-label` instead of `db`.

Update the selector so it reads `app: db`.
