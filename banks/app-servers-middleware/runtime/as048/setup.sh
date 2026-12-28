#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/billing.yml
---
# Production YAML configuration (traefik-dynamic-router-billi | app-servers-middleware/as048)
http:
  routers:
    billing:
      rule: "Host(`billing.internal`)"
      service: billing-svc
  services:
    billing-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
