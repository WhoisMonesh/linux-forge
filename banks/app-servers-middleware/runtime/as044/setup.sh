#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/api.yml
---
# Production YAML configuration (traefik-dynamic-router-api-t | app-servers-middleware/as044)
http:
  routers:
    api:
      rule: "Host(`api.internal`)"
      service: api-svc
  services:
    api-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
