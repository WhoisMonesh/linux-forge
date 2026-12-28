#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/flags.yml
---
# Production YAML configuration (traefik-dynamic-router-flags | app-servers-middleware/as070)
http:
  routers:
    flags:
      rule: "Host(`flags.internal`)"
      service: flags-svc
  services:
    flags-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
