# Fix Privileged Container Security Risk (etl)

Security admission rejected `/opt/k8s-fix/sec-etl.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
