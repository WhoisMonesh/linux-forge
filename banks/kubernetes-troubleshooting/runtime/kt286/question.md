# Fix Privileged Container Security Risk (flag)

Security admission rejected `/opt/k8s-fix/sec-flag.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
