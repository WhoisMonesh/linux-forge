#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/finance.yml
---
# Production YAML configuration (traefik-dynamic-router-finan | app-servers-middleware/as069)
http:
  routers:
    finance:
      rule: "Host(`finance.internal`)"
      service: finance-svc
  services:
    finance-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
