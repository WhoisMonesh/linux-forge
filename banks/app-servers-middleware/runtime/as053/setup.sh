#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/cdn.yml
---
# Production YAML configuration (traefik-dynamic-router-cdn-t | app-servers-middleware/as053)
http:
  routers:
    cdn:
      rule: "Host(`cdn.internal`)"
      service: cdn-svc
  services:
    cdn-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
