# Fix Privileged Container Security Risk (meta)

Security admission rejected `/opt/k8s-fix/sec-meta.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
