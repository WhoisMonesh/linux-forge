#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/cms.yml
---
# Production YAML configuration (traefik-dynamic-router-cms-t | app-servers-middleware/as056)
http:
  routers:
    cms:
      rule: "Host(`cms.internal`)"
      service: cms-svc
  services:
    cms-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
