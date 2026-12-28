# Fix Privileged Container Security Risk (iam)

Security admission rejected `/opt/k8s-fix/sec-iam.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
