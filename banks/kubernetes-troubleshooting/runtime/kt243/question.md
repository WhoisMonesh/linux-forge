# Fix Service Selector Mismatch (kiosk)

Service **`kiosk-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-kiosk.yaml` points to `wrong-label` instead of `kiosk`.

Update the selector so it reads `app: kiosk`.
