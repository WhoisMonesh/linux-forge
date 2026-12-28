#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/events.yml
---
# Production YAML configuration (traefik-dynamic-router-event | app-servers-middleware/as065)
http:
  routers:
    events:
      rule: "Host(`events.internal`)"
      service: events-svc
  services:
    events-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
