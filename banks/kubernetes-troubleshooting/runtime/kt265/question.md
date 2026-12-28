# Fix Privileged Container Security Risk (cart)

Security admission rejected `/opt/k8s-fix/sec-cart.yaml` because container **`worker`** sets `privileged: true`.

Remediate it to **`privileged: false`**.
