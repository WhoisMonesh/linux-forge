#!/usr/bin/env bash
mkdir -p /opt/compose/loki-promtail
cat <<'EOF' > /opt/compose/loki-promtail/docker-compose.yml
---
# Production YAML configuration (compose-stack-definition-lok | containers-k8s-ops/c030)
services:
  probes_unconfigured
    image: nginx:1.27-alpine
    restart: unless-stopped
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
