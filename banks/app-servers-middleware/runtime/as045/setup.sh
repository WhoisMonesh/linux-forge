#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/assets.yml
---
# Production YAML configuration (traefik-dynamic-router-asset | app-servers-middleware/as045)
http:
  routers:
    assets:
      rule: "Host(`assets.internal`)"
      service: assets-svc
  services:
    assets-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
