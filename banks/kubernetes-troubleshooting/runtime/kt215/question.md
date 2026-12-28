# Fix Service Selector Mismatch (dns)

Service **`dns-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-dns.yaml` points to `wrong-label` instead of `dns`.

Update the selector so it reads `app: dns`.
