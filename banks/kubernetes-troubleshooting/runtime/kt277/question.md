# Fix Privileged Container Security Risk (dns)

Security admission rejected `/opt/k8s-fix/sec-dns.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
