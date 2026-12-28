# Fix Privileged Container Security Risk (arch)

Security admission rejected `/opt/k8s-fix/sec-arch.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
