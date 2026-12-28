# Fix Privileged Container Security Risk (batch)

Security admission rejected `/opt/k8s-fix/sec-batch.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
