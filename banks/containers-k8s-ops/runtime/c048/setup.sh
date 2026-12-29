#!/usr/bin/env bash
mkdir -p /opt/compose/wordpress-mariadb
cat <<'EOF' > /opt/compose/wordpress-mariadb/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-wor | containers-k8s-ops/c048)
services:
  deprecated_k8s_val
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
