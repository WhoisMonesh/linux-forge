#!/usr/bin/env bash
mkdir -p /opt/compose/pg-pgadmin
cat <<'EOF' > /opt/compose/pg-pgadmin/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-pg- | containers-k8s-ops/c028)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
