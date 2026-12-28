# Fix Privileged Container Security Risk (fin)

Security admission rejected `/opt/k8s-fix/sec-fin.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
