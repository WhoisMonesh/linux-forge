# Fix Privileged Container Security Risk (idx)

Security admission rejected `/opt/k8s-fix/sec-idx.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
