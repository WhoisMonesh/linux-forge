# Fix Privileged Container Security Risk (inv)

Security admission rejected `/opt/k8s-fix/sec-inv.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
