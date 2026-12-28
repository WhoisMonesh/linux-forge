# Fix Privileged Container Security Risk (fed)

Security admission rejected `/opt/k8s-fix/sec-fed.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
