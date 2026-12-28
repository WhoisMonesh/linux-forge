# Fix Privileged Container Security Risk (img)

Security admission rejected `/opt/k8s-fix/sec-img.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
