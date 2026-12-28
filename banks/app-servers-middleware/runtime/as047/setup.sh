#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/auth.yml
---
# Production YAML configuration (traefik-dynamic-router-auth- | app-servers-middleware/as047)
http:
  routers:
    auth:
      rule: "Host(`auth.internal`)"
      service: auth-svc
  services:
    auth-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
