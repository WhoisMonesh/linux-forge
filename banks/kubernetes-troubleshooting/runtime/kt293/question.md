# Fix Privileged Container Security Risk (grpc)

Security admission rejected `/opt/k8s-fix/sec-grpc.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
