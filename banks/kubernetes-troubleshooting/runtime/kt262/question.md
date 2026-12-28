# Fix Privileged Container Security Risk (bus)

Security admission rejected `/opt/k8s-fix/sec-bus.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
