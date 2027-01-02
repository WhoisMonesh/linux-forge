#!/usr/bin/env bash
mkdir -p /opt/compose/keycloak-pg
cat <<'EOF' > /opt/compose/keycloak-pg/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-key | containers-k8s-ops/c040)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
