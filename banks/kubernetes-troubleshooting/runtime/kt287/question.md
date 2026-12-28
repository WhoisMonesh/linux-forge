# Fix Privileged Container Security Risk (flow)

Security admission rejected `/opt/k8s-fix/sec-flow.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
