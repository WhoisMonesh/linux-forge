# Fix Privileged Container Security Risk (cms)

Security admission rejected `/opt/k8s-fix/sec-cms.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
