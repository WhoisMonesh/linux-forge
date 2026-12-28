#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/forum.yml
---
# Production YAML configuration (traefik-dynamic-router-forum | app-servers-middleware/as072)
http:
  routers:
    forum:
      rule: "Host(`forum.internal`)"
      service: forum-svc
  services:
    forum-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
