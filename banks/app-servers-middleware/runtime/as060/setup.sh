#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/data.yml
---
# Production YAML configuration (traefik-dynamic-router-data- | app-servers-middleware/as060)
http:
  routers:
    data:
      rule: "Host(`data.internal`)"
      service: data-svc
  services:
    data-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
