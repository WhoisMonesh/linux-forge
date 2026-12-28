#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/helpdesk.yml
---
# Production YAML configuration (traefik-dynamic-router-helpd | app-servers-middleware/as078)
http:
  routers:
    helpdesk:
      rule: "Host(`helpdesk.internal`)"
      service: helpdesk-svc
  services:
    helpdesk-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
