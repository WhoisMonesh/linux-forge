# Fix Privileged Container Security Risk (acct)

Security admission rejected `/opt/k8s-fix/sec-acct.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
