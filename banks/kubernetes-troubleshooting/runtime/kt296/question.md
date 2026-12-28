# Fix Privileged Container Security Risk (hook)

Security admission rejected `/opt/k8s-fix/sec-hook.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
