#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/dashboard.yml
---
# Production YAML configuration (traefik-dynamic-router-dashb | app-servers-middleware/as059)
http:
  routers:
    dashboard:
      rule: "Host(`dashboard.internal`)"
      service: dashboard-svc
  services:
    dashboard-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
