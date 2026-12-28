# Fix Privileged Container Security Risk (ha)

Security admission rejected `/opt/k8s-fix/sec-ha.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
