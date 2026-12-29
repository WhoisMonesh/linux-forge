#!/usr/bin/env bash
mkdir -p /opt/compose/nats-box
cat <<'EOF' > /opt/compose/nats-box/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-nat | containers-k8s-ops/c044)
services:
  deprecated_k8s_val
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
