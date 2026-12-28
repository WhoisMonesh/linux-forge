# Fix Service Selector Mismatch (form)

Service **`form-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-form.yaml` points to `wrong-label` instead of `form`.

Update the selector so it reads `app: form`.
