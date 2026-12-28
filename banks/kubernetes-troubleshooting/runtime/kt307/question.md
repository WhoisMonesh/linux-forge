# Fix Privileged Container Security Risk (mail)

Security admission rejected `/opt/k8s-fix/sec-mail.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
