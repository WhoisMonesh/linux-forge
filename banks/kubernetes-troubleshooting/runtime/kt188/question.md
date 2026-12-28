# Fix Service Selector Mismatch (adm)

Service **`adm-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-adm.yaml` points to `wrong-label` instead of `adm`.

Update the selector so it reads `app: adm`.
