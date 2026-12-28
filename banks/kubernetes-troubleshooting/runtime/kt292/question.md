# Fix Privileged Container Security Risk (gql)

Security admission rejected `/opt/k8s-fix/sec-gql.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
