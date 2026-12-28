# Fix Privileged Container Security Risk (bak)

Security admission rejected `/opt/k8s-fix/sec-bak.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
