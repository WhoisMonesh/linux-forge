```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/cart.yml
http:
  routers:
    cart:
      rule: "Host(`cart.internal`)"
      service: cart-svc
  services:
    cart-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8551"
EOF
```
