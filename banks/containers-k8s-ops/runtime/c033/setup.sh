#!/usr/bin/env bash
mkdir -p /opt/compose/vault-consul
cat <<'EOF' > /opt/compose/vault-consul/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-vau | containers-k8s-ops/c033)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
