#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/docs.yml
---
# Production YAML configuration (traefik-dynamic-router-docs- | app-servers-middleware/as061)
http:
  routers:
    docs:
      rule: "Host(`docs.internal`)"
      service: docs-svc
  services:
    docs-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
