#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/crm.yml
---
# Production YAML configuration (traefik-dynamic-router-crm-t | app-servers-middleware/as058)
http:
  routers:
    crm:
      rule: "Host(`crm.internal`)"
      service: crm-svc
  services:
    crm-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
