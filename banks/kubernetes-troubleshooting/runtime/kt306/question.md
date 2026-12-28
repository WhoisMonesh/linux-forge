# Fix Privileged Container Security Risk (log)

Security admission rejected `/opt/k8s-fix/sec-log.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
