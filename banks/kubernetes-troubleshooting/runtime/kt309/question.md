# Fix Privileged Container Security Risk (mesh)

Security admission rejected `/opt/k8s-fix/sec-mesh.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
