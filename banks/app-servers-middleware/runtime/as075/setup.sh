#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/geo.yml
---
# Production YAML configuration (traefik-dynamic-router-geo-t | app-servers-middleware/as075)
http:
  routers:
    geo:
      rule: "Host(`geo.internal`)"
      service: geo-svc
  services:
    geo-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
