# Fix Privileged Container Security Risk (calc)

Security admission rejected `/opt/k8s-fix/sec-calc.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
