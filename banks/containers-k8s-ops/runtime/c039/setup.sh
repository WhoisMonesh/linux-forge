#!/usr/bin/env bash
mkdir -p /opt/compose/sentry-redis
cat <<'EOF' > /opt/compose/sentry-redis/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-sen | containers-k8s-ops/c039)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
