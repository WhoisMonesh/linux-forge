# Fix Privileged Container Security Risk (cli)

Security admission rejected `/opt/k8s-fix/sec-cli.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
