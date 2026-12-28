#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/export.yml
---
# Production YAML configuration (traefik-dynamic-router-expor | app-servers-middleware/as066)
http:
  routers:
    export:
      rule: "Host(`export.internal`)"
      service: export-svc
  services:
    export-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
