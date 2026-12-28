#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/hr.yml
---
# Production YAML configuration (traefik-dynamic-router-hr-tr | app-servers-middleware/as079)
http:
  routers:
    hr:
      rule: "Host(`hr.internal`)"
      service: hr-svc
  services:
    hr-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
