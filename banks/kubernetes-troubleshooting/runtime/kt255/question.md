# Fix Privileged Container Security Risk (auth)

Security admission rejected `/opt/k8s-fix/sec-auth.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
