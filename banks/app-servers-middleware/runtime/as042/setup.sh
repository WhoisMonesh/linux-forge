#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/admin.yml
---
# Production YAML configuration (traefik-dynamic-router-admin | app-servers-middleware/as042)
http:
  routers:
    admin:
      rule: "Host(`admin.internal`)"
      service: admin-svc
  services:
    admin-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
