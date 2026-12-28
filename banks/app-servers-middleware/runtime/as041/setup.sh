#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/accounts.yml
---
# Production YAML configuration (traefik-dynamic-router-accou | app-servers-middleware/as041)
http:
  routers:
    accounts:
      rule: "Host(`accounts.internal`)"
      service: accounts-svc
  services:
    accounts-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
