#!/usr/bin/env bash
mkdir -p /opt/compose/sonar-db
cat <<'EOF' > /opt/compose/sonar-db/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-son | containers-k8s-ops/c038)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
