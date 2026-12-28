# Fix Privileged Container Security Risk (cdn)

Security admission rejected `/opt/k8s-fix/sec-cdn.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
