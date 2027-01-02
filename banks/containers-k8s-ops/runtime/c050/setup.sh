#!/usr/bin/env bash
mkdir -p /opt/compose/next-fastapi
cat <<'EOF' > /opt/compose/next-fastapi/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-nex | containers-k8s-ops/c050)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
