#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/config.yml
---
# Production YAML configuration (traefik-dynamic-router-confi | app-servers-middleware/as057)
http:
  routers:
    config:
      rule: "Host(`config.internal`)"
      service: config-svc
  services:
    config-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
