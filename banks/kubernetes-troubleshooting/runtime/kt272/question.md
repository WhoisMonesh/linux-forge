# Fix Privileged Container Security Risk (core)

Security admission rejected `/opt/k8s-fix/sec-core.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
