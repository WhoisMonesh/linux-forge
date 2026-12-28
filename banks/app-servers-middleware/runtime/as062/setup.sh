#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/downloads.yml
---
# Production YAML configuration (traefik-dynamic-router-downl | app-servers-middleware/as062)
http:
  routers:
    downloads:
      rule: "Host(`downloads.internal`)"
      service: downloads-svc
  services:
    downloads-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
