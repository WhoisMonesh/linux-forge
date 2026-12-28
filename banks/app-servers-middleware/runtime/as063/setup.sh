#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/email.yml
---
# Production YAML configuration (traefik-dynamic-router-email | app-servers-middleware/as063)
http:
  routers:
    email:
      rule: "Host(`email.internal`)"
      service: email-svc
  services:
    email-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
