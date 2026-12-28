# Fix Service Selector Mismatch (job)

Service **`job-svc`** has **0 endpoints** because its selector in `/opt/k8s-fix/svc-job.yaml` points to `wrong-label` instead of `job`.

Update the selector so it reads `app: job`.
