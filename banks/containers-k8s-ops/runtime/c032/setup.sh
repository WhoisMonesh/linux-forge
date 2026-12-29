#!/usr/bin/env bash
mkdir -p /opt/compose/elastic-kibana
cat <<'EOF' > /opt/compose/elastic-kibana/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-ela | containers-k8s-ops/c032)
services:
  deprecated_k8s_val
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
