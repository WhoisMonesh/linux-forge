#!/usr/bin/env bash
mkdir -p /opt/compose/prom-grafana
cat <<'EOF' > /opt/compose/prom-grafana/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-pro | containers-k8s-ops/c029)
services:
  LEGACY_DRIFT_C029
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
