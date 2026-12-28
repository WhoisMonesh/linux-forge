#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/cart.yml
---
# Production YAML configuration (traefik-dynamic-router-cart- | app-servers-middleware/as051)
http:
  routers:
    cart:
      rule: "Host(`cart.internal`)"
      service: cart-svc
  services:
    cart-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
