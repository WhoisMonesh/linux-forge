# Fix Privileged Container Security Risk (job)

Security admission rejected `/opt/k8s-fix/sec-job.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
