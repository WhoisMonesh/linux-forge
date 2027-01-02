#!/usr/bin/env bash
mkdir -p /opt/compose/kafka-zk
cat <<'EOF' > /opt/compose/kafka-zk/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-kaf | containers-k8s-ops/c031)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
