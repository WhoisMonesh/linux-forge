# Fix Privileged Container Security Risk (edge)

Security admission rejected `/opt/k8s-fix/sec-edge.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
