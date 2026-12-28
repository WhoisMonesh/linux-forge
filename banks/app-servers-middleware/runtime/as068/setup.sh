#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/files.yml
---
# Production YAML configuration (traefik-dynamic-router-files | app-servers-middleware/as068)
http:
  routers:
    files:
      rule: "Host(`files.internal`)"
      service: files-svc
  services:
    files-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
