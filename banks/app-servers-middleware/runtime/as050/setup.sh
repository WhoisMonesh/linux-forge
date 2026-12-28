#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/booking.yml
---
# Production YAML configuration (traefik-dynamic-router-booki | app-servers-middleware/as050)
http:
  routers:
    booking:
      rule: "Host(`booking.internal`)"
      service: booking-svc
  services:
    booking-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
