# Fix Privileged Container Security Risk (ci)

Security admission rejected `/opt/k8s-fix/sec-ci.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
