# Fix Privileged Container Security Risk (bill)

Security admission rejected `/opt/k8s-fix/sec-bill.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
