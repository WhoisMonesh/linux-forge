#!/usr/bin/env bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/grpc.yml
---
# Production YAML configuration (traefik-dynamic-router-grpc- | app-servers-middleware/as077)
http:
  routers:
    grpc:
      rule: "Host(`grpc.internal`)"
      service: grpc-svc
  services:
    grpc-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:19999"
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
