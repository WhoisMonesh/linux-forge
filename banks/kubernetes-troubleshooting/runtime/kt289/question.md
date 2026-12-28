# Fix Privileged Container Security Risk (fw)

Security admission rejected `/opt/k8s-fix/sec-fw.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
