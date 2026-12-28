# Fix Privileged Container Security Risk (cron)

Security admission rejected `/opt/k8s-fix/sec-cron.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
