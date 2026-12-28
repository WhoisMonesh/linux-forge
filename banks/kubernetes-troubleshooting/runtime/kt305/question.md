# Fix Privileged Container Security Risk (kiosk)

Security admission rejected `/opt/k8s-fix/sec-kiosk.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
