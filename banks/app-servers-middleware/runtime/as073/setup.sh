#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/fraud.yml
---
# Production YAML configuration (traefik-dynamic-router-fraud | app-servers-middleware/as073)
http:
  routers:
    fraud:
      rule: "Host(`fraud.internal`)"
      service: fraud-svc
  services:
    fraud-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
