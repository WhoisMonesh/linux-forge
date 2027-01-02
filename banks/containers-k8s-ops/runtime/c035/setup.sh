#!/usr/bin/env bash
mkdir -p /opt/compose/gitlab-runner
cat <<'EOF' > /opt/compose/gitlab-runner/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-git | containers-k8s-ops/c035)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
