# Fix Privileged Container Security Risk (app)

Security admission rejected `/opt/k8s-fix/sec-app.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
