#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/feed.yml
---
# Production YAML configuration (traefik-dynamic-router-feed- | app-servers-middleware/as067)
http:
  routers:
    feed:
      rule: "Host(`feed.internal`)"
      service: feed-svc
  services:
    feed-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
