# Fix Privileged Container Security Risk (alert)

Security admission rejected `/opt/k8s-fix/sec-alert.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
