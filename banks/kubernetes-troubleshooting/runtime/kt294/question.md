# Fix Privileged Container Security Risk (gw)

Security admission rejected `/opt/k8s-fix/sec-gw.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
