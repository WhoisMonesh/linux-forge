#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/checkout.yml
---
# Production YAML configuration (traefik-dynamic-router-check | app-servers-middleware/as055)
http:
  routers:
    checkout:
      rule: "Host(`checkout.internal`)"
      service: checkout-svc
  services:
    checkout-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
