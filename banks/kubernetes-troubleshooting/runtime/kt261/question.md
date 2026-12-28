# Fix Privileged Container Security Risk (boot)

Security admission rejected `/opt/k8s-fix/sec-boot.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
