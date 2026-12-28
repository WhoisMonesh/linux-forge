# Fix Privileged Container Security Risk (crm)

Security admission rejected `/opt/k8s-fix/sec-crm.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
