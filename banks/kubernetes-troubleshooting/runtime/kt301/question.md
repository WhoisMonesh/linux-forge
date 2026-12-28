# Fix Privileged Container Security Risk (ing)

Security admission rejected `/opt/k8s-fix/sec-ing.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
