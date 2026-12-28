# Fix Privileged Container Security Risk (chat)

Security admission rejected `/opt/k8s-fix/sec-chat.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
