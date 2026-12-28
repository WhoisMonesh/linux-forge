# Fix Privileged Container Security Risk (geo)

Security admission rejected `/opt/k8s-fix/sec-geo.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
