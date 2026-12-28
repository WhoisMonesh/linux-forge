#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/catalog.yml
---
# Production YAML configuration (traefik-dynamic-router-catal | app-servers-middleware/as052)
http:
  routers:
    catalog:
      rule: "Host(`catalog.internal`)"
      service: catalog-svc
  services:
    catalog-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
