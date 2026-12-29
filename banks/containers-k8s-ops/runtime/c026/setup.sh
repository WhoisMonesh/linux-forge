#!/usr/bin/env bash
mkdir -p /opt/compose/api-redis
cat <<'EOF' > /opt/compose/api-redis/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-api | containers-k8s-ops/c026)
services:
  deprecated_k8s_val
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
