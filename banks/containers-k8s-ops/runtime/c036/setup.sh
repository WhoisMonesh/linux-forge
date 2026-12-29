#!/usr/bin/env bash
mkdir -p /opt/compose/harbor-proxy
cat <<'EOF' > /opt/compose/harbor-proxy/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-har | containers-k8s-ops/c036)
services:
  deprecated_k8s_val
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
