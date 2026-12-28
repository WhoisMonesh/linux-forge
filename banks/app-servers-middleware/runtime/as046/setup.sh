#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/audit.yml
---
# Production YAML configuration (traefik-dynamic-router-audit | app-servers-middleware/as046)
http:
  routers:
    audit:
      rule: "Host(`audit.internal`)"
      service: audit-svc
  services:
    audit-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
