#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/graphql.yml
---
# Production YAML configuration (traefik-dynamic-router-graph | app-servers-middleware/as076)
http:
  routers:
    graphql:
      rule: "Host(`graphql.internal`)"
      service: graphql-svc
  services:
    graphql-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
