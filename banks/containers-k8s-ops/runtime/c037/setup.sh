#!/usr/bin/env bash
mkdir -p /opt/compose/jenkins-agent
cat <<'EOF' > /opt/compose/jenkins-agent/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-jen | containers-k8s-ops/c037)
services:
  deprecated_k8s_val
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
