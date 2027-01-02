#!/usr/bin/env bash
mkdir -p /opt/compose/minio-mc
cat <<'EOF' > /opt/compose/minio-mc/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-min | containers-k8s-ops/c034)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
