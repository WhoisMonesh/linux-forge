#!/usr/bin/env bash
mkdir -p /opt/compose/traefik-whoami
cat <<'EOF' > /opt/compose/traefik-whoami/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-tra | containers-k8s-ops/c041)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
