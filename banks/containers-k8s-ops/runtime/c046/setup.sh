#!/usr/bin/env bash
mkdir -p /opt/compose/mongo-express
cat <<'EOF' > /opt/compose/mongo-express/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-mon | containers-k8s-ops/c046)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
