# Fix Service Selector Mismatch (bill)

Service **`bill-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-bill.yaml` points to `wrong-label` instead of `bill`.

Update the selector so it reads `app: bill`.
