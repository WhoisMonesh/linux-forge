# Fix Service Selector Mismatch (crm)

Service **`crm-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-crm.yaml` points to `wrong-label` instead of `crm`.

Update the selector so it reads `app: crm`.
