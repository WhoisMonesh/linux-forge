#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/gateway.yml
---
# Production YAML configuration (traefik-dynamic-router-gatew | app-servers-middleware/as074)
http:
  routers:
    gateway:
      rule: "Host(`gateway.internal`)"
      service: gateway-svc
  services:
    gateway-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
