#!/usr/bin/env bash
mkdir -p /opt/compose/caddy-api
cat <<'EOF' > /opt/compose/caddy-api/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-cad | containers-k8s-ops/c049)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
