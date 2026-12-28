# Fix Service Selector Mismatch (cert)

Service **`cert-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-cert.yaml` points to `wrong-label` instead of `cert`.

Update the selector so it reads `app: cert`.
