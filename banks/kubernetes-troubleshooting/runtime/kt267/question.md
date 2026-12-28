# Fix Privileged Container Security Risk (cert)

Security admission rejected `/opt/k8s-fix/sec-cert.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
