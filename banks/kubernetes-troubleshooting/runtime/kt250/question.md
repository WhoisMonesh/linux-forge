# Fix Privileged Container Security Risk (adm)

Security admission rejected `/opt/k8s-fix/sec-adm.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
