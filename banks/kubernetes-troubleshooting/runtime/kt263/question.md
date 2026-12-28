# Fix Privileged Container Security Risk (cache)

Security admission rejected `/opt/k8s-fix/sec-cache.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
