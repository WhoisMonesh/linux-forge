# Fix Privileged Container Security Risk (api)

Security admission rejected `/opt/k8s-fix/sec-api.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
