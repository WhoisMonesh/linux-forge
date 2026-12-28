# Fix Service Selector Mismatch (mail)

Service **`mail-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-mail.yaml` points to `wrong-label` instead of `mail`.

Update the selector so it reads `app: mail`.
