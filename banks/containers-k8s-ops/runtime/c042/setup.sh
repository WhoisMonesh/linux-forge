#!/usr/bin/env bash
mkdir -p /opt/compose/tempo-otel
cat <<'EOF' > /opt/compose/tempo-otel/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-tem | containers-k8s-ops/c042)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
