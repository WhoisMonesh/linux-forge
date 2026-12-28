```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/checkout.yml
http:
  routers:
    checkout:
      rule: "Host(`checkout.internal`)"
      service: checkout-svc
  services:
    checkout-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8555"
EOF
```
