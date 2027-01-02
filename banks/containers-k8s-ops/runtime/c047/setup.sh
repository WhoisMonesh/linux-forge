#!/usr/bin/env bash
mkdir -p /opt/compose/mysql-adminer
cat <<'EOF' > /opt/compose/mysql-adminer/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-mys | containers-k8s-ops/c047)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
