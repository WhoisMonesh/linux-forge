#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/erp.yml
---
# Production YAML configuration (traefik-dynamic-router-erp-t | app-servers-middleware/as064)
http:
  routers:
    erp:
      rule: "Host(`erp.internal`)"
      service: erp-svc
  services:
    erp-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
