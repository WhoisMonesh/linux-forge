#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/analytics.yml
---
# Production YAML configuration (traefik-dynamic-router-analy | app-servers-middleware/as043)
http:
  routers:
    analytics:
      rule: "Host(`analytics.internal`)"
      service: analytics-svc
  services:
    analytics-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
