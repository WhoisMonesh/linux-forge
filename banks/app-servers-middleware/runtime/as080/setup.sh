#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/identity.yml
---
# Production YAML configuration (traefik-dynamic-router-ident | app-servers-middleware/as080)
http:
  routers:
    identity:
      rule: "Host(`identity.internal`)"
      service: identity-svc
  services:
    identity-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
