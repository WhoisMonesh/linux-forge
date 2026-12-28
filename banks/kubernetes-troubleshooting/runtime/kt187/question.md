# Fix Service Selector Mismatch (acct)

Service **`acct-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-acct.yaml` points to `wrong-label` instead of `acct`.

Update the selector so it reads `app: acct`.
