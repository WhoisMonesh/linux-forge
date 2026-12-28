# Fix Privileged Container Security Risk (hr)

Security admission rejected `/opt/k8s-fix/sec-hr.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
