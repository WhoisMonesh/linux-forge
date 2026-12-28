# Fix Privileged Container Security Risk (db)

Security admission rejected `/opt/k8s-fix/sec-db.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
