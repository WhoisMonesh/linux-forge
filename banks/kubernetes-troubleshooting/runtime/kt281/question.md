# Fix Privileged Container Security Risk (evt)

Security admission rejected `/opt/k8s-fix/sec-evt.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
