#!/usr/bin/env bash
mkdir -p /opt/compose/jaeger-all
cat <<'EOF' > /opt/compose/jaeger-all/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-jae | containers-k8s-ops/c043)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
