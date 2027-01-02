#!/usr/bin/env bash
mkdir -p /opt/compose/rabbit-mgmt
cat <<'EOF' > /opt/compose/rabbit-mgmt/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-rab | containers-k8s-ops/c045)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
