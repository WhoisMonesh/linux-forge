# Fix Privileged Container Security Risk (blob)

Security admission rejected `/opt/k8s-fix/sec-blob.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
