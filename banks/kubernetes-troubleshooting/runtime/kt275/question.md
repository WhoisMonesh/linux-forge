# Fix Privileged Container Security Risk (data)

Security admission rejected `/opt/k8s-fix/sec-data.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
